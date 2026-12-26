;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; content coding negotiation
(import
  :std/net/http/server/encoding
  :std/test)
(export
  encoding-test)

;; the coding negotiated among br, zstd and gzip for the given field values
(def (negotiate . fields)
  (negotiate-content-coding
   (request-accept-encoding
    (map (cut cons "Accept-Encoding" <>) fields))
   ["br" "zstd" "gzip"]))

(def encoding-test
  (test-suite "content coding negotiation"
    (test-case "the fields of a request, combined in order"
      (check (request-accept-encoding [["Host" . "localhost"]]) => #f)
      (check (request-accept-encoding [["Accept-Encoding" . ""]]) => [])
      (check (request-accept-encoding
              [["Accept-Encoding" . "br;q=0.5 , ,GZIP"]
               ["Host" . "localhost"]
               ["Accept-Encoding" . "deflate;q=0., x-gzip;q=0.2"]])
             => [["br" . 500] ["gzip" . 200] ["deflate" . 0]]))

    (test-case "empty members and duplicate codings across fields"
      (check (negotiate ",gzip,,br,") => "br")
      (check (negotiate "," ",") => #f)
      (check (negotiate "gzip,,br" "br;q=0" "x-gzip;q=0") => #f))

    (test-case "duplicates across the transition to indexed lookup"
      (check (request-accept-encoding
              [["Accept-Encoding" . "gzip,b,c,d,e,f,g,h,i"]
               ["Accept-Encoding" . "j,x-gzip;q=0,j;q=0.1"]])
             => [["gzip" . 0] ["b" . 1000] ["c" . 1000] ["d" . 1000]
                 ["e" . 1000] ["f" . 1000] ["g" . 1000] ["h" . 1000]
                 ["i" . 1000] ["j" . 100]]))

    (test-case "qvalues are 0 to 1 with up to three decimals"
      (check (request-accept-encoding
              [["Accept-Encoding" . "a;q=1, b;q=1.000, c;q=0.001, d;Q=0.5, e;x=y;q=0.25, f"]])
             => [["a" . 1000] ["b" . 1000] ["c" . 1] ["d" . 500] ["e" . 250] ["f" . 1000]])
      ;; anything else refuses the coding
      (check (request-accept-encoding
              [["Accept-Encoding" . "a;q=1.5, b;q=0.0001, c;q=2, d;q=, e;q=.5, f;q=-0, g;q=0.5x"]])
             => [["a" . 0] ["b" . 0] ["c" . 0] ["d" . 0] ["e" . 0] ["f" . 0] ["g" . 0]]))

    (test-case "the highest quality, then the server's order"
      (check (negotiate "br;q=0.1, gzip;q=1") => "gzip")
      (check (negotiate "gzip, zstd, br") => "br")
      (check (negotiate "zstd;q=0.9, br;q=0.900") => "br")
      (check (negotiate "gzip;q=0.5") => "gzip")
      (check (negotiate "deflate" "gzip") => "gzip"))

    (test-case "refusals"
      (check (negotiate "gzip;q=0") => #f)
      (check (negotiate "gzip, gzip;q=0") => #f)
      (check (negotiate "gzip" "gzip;q=0") => #f)
      (check (negotiate "br;q=0, *") => "zstd")
      (check (negotiate "*" "br;q=0") => "zstd")
      (check (negotiate "*;q=0") => #f)
      (check (negotiate "*;q=0, gzip") => "gzip"))

    (test-case "identity"
      (check (negotiate) => #f)
      (check (negotiate "") => #f)
      (check (negotiate "identity") => #f)
      (check (negotiate "gzip;q=0.5, identity") => #f)
      (check (negotiate "gzip, identity") => "gzip")
      (check (negotiate "*, identity;q=0") => "br")
      (check (negotiate "*;q=0.5, gzip;q=0.4") => "br"))))
