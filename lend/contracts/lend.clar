;; genesis-lend-token.clar
;; glUSD - Genesis Lend USD Stablecoin (SIP-010 compliant)
;; Minted when a user borrows, burned on repayment

(define-fungible-token glUSD)

(define-constant CONTRACT_OWNER tx-sender)
(define-constant ERR_OWNER_ONLY     (err u100))
(define-constant ERR_NOT_AUTHORIZED (err u101))

(define-public (transfer
    (amount uint)
    (sender principal)
    (recipient principal)
    (memo (optional (buff 34))))
  (begin
    (asserts! (is-eq tx-sender sender) ERR_NOT_AUTHORIZED)
    (try! (ft-transfer? glUSD amount sender recipient))
    (match memo to-print (print to-print) 0x)
    (ok true)))

(define-read-only (get-name)         (ok "Genesis Lend USD"))
(define-read-only (get-symbol)       (ok "glUSD"))
(define-read-only (get-decimals)     (ok u6))
(define-read-only (get-balance (who principal)) (ok (ft-get-balance glUSD who)))
(define-read-only (get-total-supply) (ok (ft-get-supply glUSD)))
(define-read-only (get-token-uri)    (ok (some u"https://genesislend.xyz/token/glusd")))

(define-public (mint (amount uint) (recipient principal))
  (begin
    (asserts! (is-eq tx-sender CONTRACT_OWNER) ERR_OWNER_ONLY)
    (ft-mint? glUSD amount recipient)))

(define-public (burn (amount uint) (owner principal))
  (begin
    (asserts! (is-eq tx-sender CONTRACT_OWNER) ERR_OWNER_ONLY)
    (ft-burn? glUSD amount owner)))