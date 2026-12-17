Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B242F606A32D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 10:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CcuY44k1;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDro6wU9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8FCDA60B36;
	Thu, 17 Dec 2026 10:24:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GiSTrxBYHXEG; Thu, 17 Dec 2026 10:24:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B464E60ED7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797503043;
	b=TwfEYfh9ozTpbjUcZUWBkqa8Ow20hNZ8dXePIMcoFTCVFIzI+6AhuwXPMWtywFnQ3FDq
	 TkD6cv8HJi5MoSMHKjUgN2zikHPQ1/oNEmHWgx+DkKB/z5oxXOv0FGQSGVLIqydqUkYOL
	 cVe3K9jENzbvlYvK570tT3C/AnSmhhuLtmYP6+kPERmpUCBdPm0TqryqgyT3q6eX8ix+V
	 iLjz8tTL+KwTcupJaqvbIy7vy1olmzjrQVnvOgHMTpdootSqqKHC34EIycAd/IwpEQkPS
	 +sNOTpMk1siNnwVoMP5YSJhcBKktXSvTbbyQXRGHUHMma1ihiqegUFLP3Zdcng77MYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797503043;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=2N0lhNsjtu1ZEKkzhVAXLNYnW1UWMVglwXbPq9ZP8B4=;
	b=WGpNBBz2sfJPCbZG2Ciy7Ax+4pDjZUBwWRcEpIBTP5YT8VAFYibTJzfm/5veXGI6U1Tr
	 yzRh4lIaXSIZNJFsLtCDnMXgyojFxVy3gY/ytF378Z6I6WuDeug7oWaV3p7k2Q3517XfF
	 lly9VsQdFzAT6a/ve+5nOtfwZkWENAR0Ub+CmfQtb6k2zqkRZq0QNlTnNAO5KaMcnzMFX
	 BtwEQ8SOzUdukPrw1VWypNSv5ehewTwZr8PD0YFBD3NN/qf725dTLsWXiNHHdVJSSlBxK
	 fNtKBdO6DbUkbvk7MYGlu2bxrEZ1ZFG6+FzwsIAM+Rfu5ywJA7ZXxXYa3YvfUiJLs4w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797503043;
	bh=2N0lhNsjtu1ZEKkzhVAXLNYnW1UWMVglwXbPq9ZP8B4=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=CcuY44k1e4D94GgIoPraiizihhZvq7+fLsGQQ0u1p2Mv5Mn/nEcMD8eHsWphCH9zT
	 ubuzJ60PcNKDuC+AL80jA1v1tFrZWzpGdNxPyUSS97WQXFtbapE07mLDEHSj911bQm
	 pjST+zyfV8UmI+WqhK9oTPujNM8YZiHAf7/65tgKJoDbGlEBvO2RYNGTPun3p8dgSS
	 HavgPa03er8R1FeDaxpGqlivoRx/ROsyw0L0dQEnVeoCYDzVM5PJJWpAbD0LV5IJ16
	 CrNvrVT3FiOYrP/uyqCFDv1WTWDA0D9HAHljCJwJCM2G3UvnZM9y9GGbsij9wYGfd9
	 U52wP1zy1dNBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B464E60ED7;
	Thu, 17 Dec 2026 10:24:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 82011105
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 66DAA406F4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rzvz8B6w2hZz for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 10:24:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8F51F4067E
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=eDro6wU9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8F51F4067E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:23:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BFC8F6120A;
 Thu, 17 Dec 2026 10:23:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 658801F01564;
 Thu, 17 Dec 2026 10:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797503037;
 bh=2N0lhNsjtu1ZEKkzhVAXLNYnW1UWMVglwXbPq9ZP8B4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=eDro6wU977LA8jpT6qQV9nwWDr5JS7UEo1vSgoCYLNiN7lH+1xAljThpjQHGEUx7O
 H0hDTP+NoNlyJEtpF7FoX/IclzbdHGoWbuW54FsDVeh5+7kmfOV9CjAM3R6hcClCBg
 ZY3OO6wZD1CTIfcpUAc6zn+sbJi1DPWruRO1BTGELakfjxxuUAlnk4q9O2xZdOZkPv
 qjWsypdeZrZ25jbfs5YCZrbVHz/tGvqNE7JmxklneuzXuji48Znt5hFGkuNByoUqpq
 2EGmwmU60bKU/QhBgMwceeghgD2ItpK36b0URPdvloXQqUgzrT3YTgKAFz1yB+wlhD
 /ujqaYmCQH5pg==
Message-ID: <sashiko-outbox-275019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v2 01/14] libie: wipe copied small send buffers
 on release
To: "Stan Iliev" <stani@google.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261216102331.1525250-2-stani@google.com>
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-2-stani@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:23:57 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] libie: memzero_explicit(NULL, 0) in libie_ctlq_xn_rel_tx_buf()
--

commit 7b920fa2e1d8164389c9817125c944f5ea48321f
Author: Stan Iliev <stani@google.com>

libie: wipe copied small send buffers on release

This commit wipes the reused per-transaction DMA buffer for small
control queue send messages on release and on send failure, and orders
the wipe before transaction reuse.

> diff --git a/drivers/net/ethernet/intel/libie/controlq.c b/drivers/net/et=
hernet/intel/libie/controlq.c
> index 6214fc036ce5f..c31d3c9e792a5 100644
> --- a/drivers/net/ethernet/intel/libie/controlq.c
> +++ b/drivers/net/ethernet/intel/libie/controlq.c

[ ... ]

> @@ -1132,10 +1141,21 @@ static void libie_ctlq_xn_rel_tx_buf(const void *=
ctx,
>  {
>  	const struct libie_ctlq_xn_rel_tx_ctx *rel_ctx =3D ctx;
> =20
> -	if (!libie_cp_can_send_onstack(dma_mem->size)) {
> -		libie_cp_unmap_dma_mem(rel_ctx->dev, dma_mem);
> -		rel_ctx->rel_tx_buf(dma_mem->va);
> +	/* Small messages are copied into the buffer of their transaction,
> +	 * which is reused: wipe the copy, the message may hold secrets, e.g.
> +	 * crypto keys
> +	 */
> +	if (libie_cp_can_send_onstack(dma_mem->size)) {
> +		memzero_explicit(dma_mem->va, dma_mem->size);
> +		/* libie_ctlq_send_clean() clears the message next, which lets
> +		 * libie_ctlq_xn_pop_free() reuse the buffer
> +		 */
> +		smp_wmb();
> +		return;
>  	}

[Severity: Low]
Can this call memzero_explicit(NULL, 0) when cleaning a zero-length
message?

libie_cp_can_send_onstack(0) returns true.  On VF hard reset,
idpf_send_vf_reset_msg() posts a VIRTCHNL2_OP_RESET_VF message with
send_mem.va =3D=3D NULL and send_mem.size =3D=3D 0 directly onto adapter->a=
sq,
before idpf_deinit_dflt_mbx() calls idpf_mb_clean().

If the device has set LIBIE_CTLQ_DESC_FLAG_DD on that descriptor,
libie_ctlq_send_clean() invokes rel_dma_mem(), calling
memzero_explicit(NULL, 0) (undefined behavior in C) and an unnecessary
smp_wmb().  Returning early when !dma_mem->size would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216102331.1525=
250-1-stani@google.com?part=3D1
