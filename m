Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26128606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 08:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BurwDRgI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L08Mvrbc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F290A40B45;
	Thu, 10 Dec 2026 08:13:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yo8vRNKcsg9o; Thu, 10 Dec 2026 08:13:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 39B8B40A93
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796890386;
	b=cfx7j5L0ST8tHkEEyaXznyDTvsHjxDsjDtoDBsxXWxFHDCoq4VsSvOyhUSmj18RinG0x
	 s2ZCiQBkii0SYHgFa5TbIRlByWrZU3vlTgYZqIvEl5DtB1kNFpIKTzoXMHFuBHj13QFJ6
	 4QmYpRcjvxslXoLsNYrXGV1iEdUld+wQ/3r4gJIwHyucGxipd1p1FBqXLV5h8p/OM8dR1
	 WMnPCF4iDlRFWghQmBi7OgSNXay/YbH4POut+NTTKSKVOh5FgxaZzV1s3CjnWsioU3sE2
	 z77Of7mszDPTjrYB0Q+J2DeyP4wOZUxcwS7YVm7Jcc3lXspiW1reviPSlx8NKJaFSbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796890386;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=Z1fZ1gKYuyLVD+qTlLd4n6IY5utRJajtc+zCi9alevQ=;
	b=X0fWuRv02byhfKzLDvaGh4AGHDUFEaA8MXR2MZv4VIF+0TS9mU1IV/Bf8fN/1BW/CfGG
	 7va9pcxE7WBwBguXjOSTxVciRAORa/Vj2QPK76Mhq1gsO7gq8ftUwBSFHwEn8ywlTsMB0
	 eON3YYuwi58aA4kr0tP5mccisT0BWC5Igpz7nVlsO/ogayPWUCsAEjd7AnFhn6pFSzJCy
	 KybxTZLNQrbnncFZNviUtjfIFBO4HBOMp5sB3mtR6lhuGtAriA/LyqyVIoHOUD7oFkdmR
	 59qv5AdGbqGjB8vqQJCRWoF1wnKf9cg+ZPASuFTvWdi77ZwFYXDKkEwROUaZj3vO9uw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796890386;
	bh=Z1fZ1gKYuyLVD+qTlLd4n6IY5utRJajtc+zCi9alevQ=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=BurwDRgILlIsgsGXZXmc5JYlYIrb6Q+sn6hwrhJTctoEL99VHEaSByDChOTuIbNp+
	 NXAPRo3yPHkR6XSDnan1fCcZ+pGk3jEa/5J++5CYuYhtbvCBIQK9mUJmrQjWEG/bAF
	 3dtoj40yOrMF1g5LvjFfKusDfROyp/3BeZrJ+1PU2TM+ZmDnfuraEtMlm9ngyHkYfr
	 vIcgkOk0SWU+wvUGj0Lo/XQ9pMoLn2IUoXyO+mfOmLxdQaIVzka2YGqEiHbMBTMbcB
	 pAE+FPw2Od79ASjHp0Ee4G5tqMIdy7iP6yJhjpCFwja4/D4/82iJhi3PFCjZTOA8xF
	 MhOXhxFVcOWkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 39B8B40A93;
	Thu, 10 Dec 2026 08:13:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4DB1225E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:13:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3F69C40384
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:13:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eouG5s7SImBU for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 08:13:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 227A740071
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=L08Mvrbc
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 227A740071
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 08:13:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B98D061184;
 Thu, 10 Dec 2026 08:13:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FFBA1F00A06;
 Thu, 10 Dec 2026 08:13:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796890382;
 bh=Z1fZ1gKYuyLVD+qTlLd4n6IY5utRJajtc+zCi9alevQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=L08MvrbcasE3KMCrfVyH7gKZSErvqvLWQhrhrLByUc55HQ4kJkibIc05RsRJq8OGn
 kGzM056nCOBMNkI5AFdRUjz0tKzNY+LYtdSRFhqWpxwLYr1HDH1PlK9fHLhpxU8Tif
 1mJtO3hrf4KUpKh5ecsrS5RjN1v7YOZnnESpLutJ+WT8QC1f9hQWi/QkAJR9PfOM6J
 Cd57hM0vplzxVkbr1ytZHQALFL9msU3aYhIPsqOubVB7toF8efi5OIQBWNMbi8qEI1
 ppjsrwM0y6GOeJPMDHDAVnD9/xMs8Q3KMWB6YGnsUgChiVr9yjdd8Oj5hcdWP//8Au
 E5y8Xt8XuWo6w==
Message-ID: <sashiko-outbox-260497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v2] igb: report the EEE LPI counters in the
 ethtool statistics
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261209081232.54935-1-maxime.chevallier@bootlin.com>
References: <20261209081232.54935-1-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:13:02 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] igb: E1000_TLPIC and E1000_RLPIC not cleared in
  igb_clear_hw_cntrs_82575()
--

commit 505a54dd1e0772009c8583f8d8cdb7a05a636ce8
Author: Maxime Chevallier <maxime.chevallier@bootlin.com>

igb: report the EEE LPI counters in the ethtool statistics

This commit adds the clear-on-read EEE Tx and Rx LPI counter registers
(E1000_TLPIC and E1000_RLPIC) for i350, i210, and i211 devices,
accumulates them in igb_update_stats(), and exposes them via ethtool
statistics as tx_lpi_count and rx_lpi_count.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 140013b96a833..32a5a532d5c2f 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -7076,6 +7076,17 @@ void igb_update_stats(struct igb_adapter *adapter)
>  		adapter->stats.b2ospc +=3D rd32(E1000_B2OSPC);
>  		adapter->stats.b2ogprc +=3D rd32(E1000_B2OGPRC);
>  	}
> +
> +	switch (hw->mac.type) {
> +	case e1000_i350:
> +	case e1000_i210:
> +	case e1000_i211:
> +		adapter->stats.tlpic +=3D rd32(E1000_TLPIC);
> +		adapter->stats.rlpic +=3D rd32(E1000_RLPIC);
> +		break;
> +	default:
> +		break;
> +	}
>  }

[Severity: Medium]
Should E1000_TLPIC and E1000_RLPIC also be cleared in
igb_clear_hw_cntrs_82575() for e1000_i350, e1000_i210, and e1000_i211?

Because MAC software reset does not zero statistics registers,
igb_init_hw_82575() calls igb_clear_hw_cntrs_82575() on probe, resume,
and reset to flush all clear-on-read counters, including the
device-specific registers through E1000_LENERRS and E1000_SCVPC.

Without clearing E1000_TLPIC and E1000_RLPIC there, stale LPI counts
latched before probe (for example across a module reload or kexec) are
folded into adapter->stats.tlpic and adapter->stats.rlpic on the first
igb_update_stats() call, giving inaccurate ethtool LPI statistics.

Since igb_down() calls igb_update_stats() before igb_reset(), flushing
both registers in igb_clear_hw_cntrs_82575() under the same MAC type
check avoids losing active-link counts and matches
igc_clear_hw_cntrs_base().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209081232.5493=
5-1-maxime.chevallier@bootlin.com?part=3D1
