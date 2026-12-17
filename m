Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBB2606A331
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 10:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=iFjgQCx2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxSuz6W3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 43BE640C11;
	Thu, 17 Dec 2026 10:24:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CPnuNwfA63j9; Thu, 17 Dec 2026 10:24:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7497640C41
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797503045;
	b=qWN1rLyeKjLKlrrs9ry06AxZWP+qOPHe7GofQi51SYmv1EGNtJuRx67pGEUe7OLE+Gwf
	 AgnTy79IIiNOoIYuy/Jl+gt4ep0Fiu9DbfdArda+Z/TEmr1Vhus0bLG1fQEextqDi42xj
	 h8spPW/uJ3riYy6hXrOUcfMXYudBVk97N4WBDOy2fEPIfSZso9ksbuOJ9rFlpo7mzQ7Yj
	 fmFmQMVvdLqHTIASiQvDmCuFSmUD5Sc3tbbN3iMmsQXVkXd3Bnj6VPtTUW47WtuiA/OB8
	 o2rbtg9M75wqf2IbxW0PFvPK2RKOKIq90Qz2mhsQLPSlIhmCfT5fVHm+ph+fIexryJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797503045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=wtRKaCAg4AubUS4/bOmbKIO89eSxzTiH2I/BBPr0M1Q=;
	b=lirpXdkzERVINfGslbHc8PFSnK3SBychROL7BrlFNzaf1lnzTUOIYIaTig7UzEX0N4Li
	 GHf+uc3p+64PyLYpfeLWrZqP6+7NvqiHD734HcHJcNGh1eQs4lMVJpitJo0WOWMjee3Qb
	 v1bq6pxhivVX6mpiYcgsNd6SfM7y6dwNp2I5b+1Q63XKIZOwpenDRojX8BqfQmMyoFniv
	 xuvZJ54QtXvKOdxxlm3/7qQY4oo8YFKKVMKgO12K2cfH9S7aTmQrGhw3oFXexCIbX/RVF
	 x5O883Q6QfE4mrzxAEmKSTN9wKt5Wsws8QpONn5EgvgSjRkmIzwRH4o0NydmkozvH0g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797503045;
	bh=wtRKaCAg4AubUS4/bOmbKIO89eSxzTiH2I/BBPr0M1Q=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=iFjgQCx2MrOu0VPvIHSPjZTgy8Y46UhWIt83p7A+nE76Um/PRJBJegU0T48CgkjOA
	 ds4/VzSRM5HInpxq4f292thbvBkVlhqItDz9WL0otCs5ymx6avJtzEgI3/uore6XjK
	 OLFgy9SMEiip/sSuVoVrjSKxDs/Nk00rYKSyP/0E0JKErZNKpReL0Htz5Tf20QaO1C
	 FA8gZNVDx5195DTccj2vD0TrnSyReNojAC6X8wp2U6JUYP/YSS2c4Y6IJUWG9orrTV
	 I/18BonQLF071r5Mg5RClPDtCVR2dW6WBmNdn+KAN4PKvJTv3QtF4ncF14V/U7q8Fe
	 p7VYGNh+fL96w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7497640C41;
	Thu, 17 Dec 2026 10:24:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0827E1836
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EE606820D3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wZA1HOiRI0Ek for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 10:24:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ACFDF820C1
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=DxSuz6W3
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ACFDF820C1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:23:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E524C61239;
 Thu, 17 Dec 2026 10:23:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 876341F00936;
 Thu, 17 Dec 2026 10:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797503038;
 bh=wtRKaCAg4AubUS4/bOmbKIO89eSxzTiH2I/BBPr0M1Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=DxSuz6W3XndBHoOPRneV0n6s3+9bs6Np51xFMjl9t7WxSZdu+Wf3V5IjVI4Dyo5jq
 1mN1JLnHS0DKITriwS5/9oo9StlYO5hvlePCdI3s015o4LWyIZdhknRBe1uya58Cs8
 t6K9V5bHckoksc38ukaDkF/cxfGrdbgWRBcY3a8wNZlVn5XW3xRSNsOpfq/Sl0Xr/o
 WRoYWMsXmrn22BXw2SDAzNJKozU9ixR/a6+9fY+f9CobU3/CibV0/pSDcVUA6Sfqof
 vkSebzc3/OQrEauCxGk/NqPVrtVbBI5KKK0UlDeZHeAonYEPVJrr+nhVDab2ClbPQy
 NwnZLryyvSHSA==
Message-ID: <sashiko-outbox-275025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v2 07/14] idpf: psp: add support for psp rx key
 allocation
To: "Stan Iliev" <stani@google.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261216102331.1525250-8-stani@google.com>
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-8-stani@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:23:58 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] idpf: psp: 32-bit signed atomic_t overflow on keys_allocated
  counter
- [Low] idpf: psp: unread RX key replies not wiped on mailbox teardown
--

commit f7345b1c4f7d712503de073e0a92ef02c0b10e11
Author: Stan Iliev <stani@google.com>

idpf: psp: add support for psp rx key allocation

This commit adds on-demand PSP RX key allocation via
VIRTCHNL2_OP_PSP_ALLOCATE_KEYS, wires up the rx_spi_alloc PSP device
operation, and wipes RX keys from mailbox buffers on both normal and late
replies.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net=
/ethernet/intel/idpf/idpf_psp_def.h
> index 0829d0bbd92b2..5de8119959d3f 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h

[ ... ]

> @@ -27,6 +45,8 @@ struct idpf_adapter_psp {
>  	u32 sadb_entries;
>  	u8 saidx_width;
>  	u32 psp_caps;
> +	u32 vport_id;
> +	atomic_t keys_allocated;
>  	struct psp_dev *psp_dev;
>  	struct psp_dev_caps caps;
>  };

[Severity: Low]
Can keys_allocated overflow a signed 32-bit atomic_t on long-running hosts?

It is only reset in idpf_psp_init() and incremented on every RX key
allocation in idpf_send_allocate_psp_key().  At a few hundred allocations
per second without a hard reset, it wraps past INT_MAX into negative values
and corrupts counter reporting.  Using atomic64_t avoids this wraparound.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/driver=
s/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> index ba114324d8183..84f2bb7491d8e 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
> @@ -135,3 +135,85 @@ int idpf_send_get_psp_caps(struct idpf_adapter *adap=
ter,

[ ... ]

> +void idpf_psp_recv_late_reply(struct idpf_adapter *adapter,
> +			      const struct libie_ctlq_msg *ctlq_msg)
> +{
> +	const struct kvec *buff =3D &ctlq_msg->recv_mem;
> +
> +	switch (ctlq_msg->chnl_opcode) {
> +	case VIRTCHNL2_OP_PSP_ALLOCATE_KEYS:
> +		if (buff->iov_base)
> +			memzero_explicit(buff->iov_base, buff->iov_len);
> +		break;
> +	default:
> +		break;
> +	}
> +}

[Severity: Low]
Can an unread late VIRTCHNL2_OP_PSP_ALLOCATE_KEYS reply still leave a
plaintext RX key in freed mailbox memory on teardown?

idpf_psp_recv_late_reply() only runs if mbx_task polls arq before teardown.
If a late reply arrives in arq and idpf_deinit_dflt_mbx() runs during reset
or device removal first, it cancels mbx_task and calls libie_ctlq_xn_deinit=
()
-> libie_ctlq_deinit() -> libie_ctlq_remove() -> libie_ctlq_free_fq().

libie_ctlq_free_fq() returns uncleaned arq buffers to the page pool and
destroys it via libeth_rx_fq_destroy() without zeroing them, leaving the
128-bit RX key in freed kernel pages when init_on_free is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216102331.1525=
250-1-stani@google.com?part=3D7
