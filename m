Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE7C606A32D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 00:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nvwfB3+J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2z+6jI7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 454C9606F1;
	Sat, 19 Dec 2026 00:14:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DiyzsTczX0bN; Sat, 19 Dec 2026 00:14:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6063160AC8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797639254;
	b=fUtnOGAVpc8ui3RtDPkKZT8AwmuBQKKkRA3n8U6U3W4r/1eA1o7wnEnjgH94yK0YrFP5
	 +Kl5uDz+yqIBzvIWowKXwgjxjCvN2ZmJFJAUvpbYonUG/VuX85rgrGCZBAzf84AT7hJt1
	 mP/pm1c/i1Frjso6R8KYrgeFXxqFRGgjMvL6e5xevdGiCKnFwXFI/TLTXf+2APFmE7PKP
	 rAZJuNgwcc/5mPvzmkVGzFEtwnw74ds/CeIyjO9+8JomeWmEPN87zcDuV672xGFcRleEZ
	 +OfHVH3+XrsJXXxz/+IuwUaHmiBIa5FBxtyIR/jzluiugMIsaHj+uuqRiFkESSo598g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797639254;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=5bOjKA3Wj6yMwqWAatsSju/JXuMf+Z/9DoJMMPgcWPg=;
	b=LFkf5+KxdBNtzUW+2Kt4FQJM2ZfGCmmJB6UCLSOnu47yMeUfOUSn2e1mxYjXIKHxS1LV
	 sml3EJKADcH+hp+adKDcLFA0IbY2eSCS0ERaW4oOVmZQSQhlBvN8/s1qIPshhPPb3xX+k
	 jcbGMA6zcga9vCDZSicbcV++bM8ZmpT7LEGArQSvQ5N6fjzAIDe/jqfdQEBp08b+B2ClL
	 11jqXdq2BgXqNSt/Pv3kzTrPyzyStoem2dd31L1ohXiXym3xrMj3v7R7EY0X0EKyz8DDO
	 hI9rHgH8XZ7gkwYSINkF5Y7sCLfYwt9pbJ4jsBpA2LWE0EJGMFSQ1xJcR4oy8Q01ZPg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797639254;
	bh=5bOjKA3Wj6yMwqWAatsSju/JXuMf+Z/9DoJMMPgcWPg=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=nvwfB3+JTffJT7vOVltxrgO0+FO3M/pOxzn/cSCgLGq7n97MGnVtK6Yh56DiTMg78
	 V16aH0dKfC8RDJw1OTaR11x8cKCp7RRykCp9EXcA4Dzp+M3pvPiFDYKiru01Nw+qjG
	 298GI/3CFxep6DdWpv4aoR+CxPi4zK95NIB7ziL7DZ8ND20Y2kucr3nU6WB0gJC6Cx
	 gXravCsEfO4fPoVw3djfZdU9ngQysuLxLlz4Q4swQkxRwDBiKMrtAtgzYCzpb2Uvrz
	 U0Y4qRuh4sbLReC0Ex87H1x7LcG1ps1LrQzmyNI1Rab+hTurixRQ+OHD89HOo6LgLX
	 lnP7uGWqqw0Pw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6063160AC8;
	Sat, 19 Dec 2026 00:14:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D10184BD
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:14:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C2C4A822C9
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:14:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8EkRtURboxDA for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 00:14:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CC6A18214E
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Z2z+6jI7
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CC6A18214E
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 00:14:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 648F544FDA;
 Sat, 19 Dec 2026 00:14:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33DE81F000D9;
 Sat, 19 Dec 2026 00:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797639250;
 bh=5bOjKA3Wj6yMwqWAatsSju/JXuMf+Z/9DoJMMPgcWPg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Z2z+6jI74xJdicbNqsItHleKmtt1/uiXCEfX9agmh1WbQZHoWkKCr/c83o5stLeKK
 w3QrqJsTSyMpWcpCB+L2JnxLB4dgWcRF9i41yheF41+ztd+7XHTnlmgBILez2JzyVx
 w2HCZjVpOzw8ASU3y/QwM/q7I2dmpgRX7aRik/u74Orbj5RNDH3DSJWwxnwp8upek/
 FeC/NNR9pyzBSmnXxoMesgyuj4J7UpPS8bBKaFa/kZog9LUUkJZrx9soQ5rS+RuJMn
 M5o8fXcA4upAAFIMJwRsyfLVZbT3MooPGYLy8PpBhc6mmqLvFpe25lsGDgBhSN0ewA
 SdVfs3E2064IA==
Message-ID: <sashiko-outbox-278847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] i40e: free the armed xdp_buff when cleaning the Rx
 ring
To: "Michal Schmidt" <mschmidt@redhat.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261218001350.424270-1-mschmidt@redhat.com>
References: <20261218001350.424270-1-mschmidt@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 00:14:09 +0000
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] i40e: i40e_set_ringparam() clones armed xdp_ctx causing
  double-free and UAF
--

commit 794a342a3f2409636cda1855a994b21ebecd7fb9
Author: Michal Schmidt <mschmidt@redhat.com>

i40e: free the armed xdp_buff when cleaning the Rx ring

This commit returns any partially assembled xdp_buff in
i40e_clean_rx_ring() and clears its data pointer before freeing the Rx
ring buffers.

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/et=
hernet/intel/i40e/i40e_txrx.c
> index 7f68adb5109b0..0fa7b0ce66a61 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> @@ -1470,6 +1470,19 @@ void i40e_clean_rx_ring(struct i40e_ring *rx_ring)
>  	if (!rx_ring->rx_bi)
>  		return;
> =20
> +	/* Return the buffer of a multi-buffer packet whose remaining
> +	 * descriptors were never processed.  i40e_clean_rx_irq() can exit
> +	 * mid-packet ("if (!size) break") and keeps the state across polls
> +	 * by design; after this function frees the ring buffers the armed
> +	 * xdp_buff would point into freed memory, so drop it first.
> +	 * xdp_return_buff() consumes the pending handoff references so the
> +	 * slot drain below returns the pages exactly once.
> +	 */
> +	if (rx_ring->xdp_ctx.xdp.data) {
> +		xdp_return_buff(&rx_ring->xdp_ctx.xdp);
> +		rx_ring->xdp_ctx.xdp.data =3D NULL;
> +	}

[Severity: High]
Can this trigger a double free on live Rx pages during ethtool -G error
unwinding, and still leave a stale xdp_ctx on the success path?

Before calling i40e_down(), i40e_set_ringparam() clones each live ring
into a temporary array while NAPI is still running, clearing desc, rx_bi,
and xdp_rxq but leaving rx_rings[i].xdp_ctx copied from the live ring:

drivers/net/ethernet/intel/i40e/i40e_ethtool.c:i40e_set_ringparam() {
    ...
			rx_rings[i] =3D *vsi->rx_rings[i];
			rx_rings[i].count =3D new_rx_count;
			/* the desc and bi pointers will be reallocated in the
			 * setup call
			 */
			rx_rings[i].desc =3D NULL;
			rx_rings[i].rx_bi =3D NULL;
			/* Clear cloned XDP RX-queue info before setup call */
			memset(&rx_rings[i].xdp_rxq, 0, sizeof(rx_rings[i].xdp_rxq));
    ...
}

If i40e_alloc_rx_buffers() or a later queue setup fails, rx_unwind calls
i40e_free_rx_resources() -> i40e_clean_rx_ring() on the clone while
vsi->rx_rings[i] is still active.  The new xdp_return_buff() call then
causes a regression by dropping page references owned by the live ring.

On the success path, i40e_down() clears xdp_ctx.xdp.data, but
*vsi->rx_rings[i] =3D rx_rings[i] restores the pre-down clone pointing into
freed pages.  Since xdp_init_buff() in i40e_configure_rx_ring() does not
clear xdp.data, the next received packet still hits the use-after-free.

Zeroing rx_rings[i].xdp_ctx alongside rx_rings[i].xdp_rxq in
i40e_set_ringparam() would prevent both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218001350.4242=
70-1-mschmidt@redhat.com?part=3D1
