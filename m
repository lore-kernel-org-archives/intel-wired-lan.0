Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C9FD606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 07:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=DbmAgpP3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hba1zW8S
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 19B3B60B16;
	Thu, 24 Dec 2026 07:56:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4Ga_1vH84LRG; Thu, 24 Dec 2026 07:56:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 536DB60B20
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098979;
	b=tNLFdfRNUhawi0WJbjTy/pl0JujISyz77NWzDTTBgfWoQFLNzd5SfKEKCCMmxWMiEctT
	 G2glXVhN9xy1S39giawGw0A6Nl9LiYooJPk+W9zf04L2wV5yl2iBKtMTIIi7YWqw2IAit
	 FSp/KBGMlyAAwvdH7g3vOGN2lg+MrJ4M/WViVAupkIeD6nGhxoav4HO8XuPtYBXdWs6wP
	 l1bchd1OBxk28H4sx1fTbmsbVrQBgMUH6MV7u7o+JKAHYp9PECM33a8f10Ih2Y0RTgQM3
	 SOI+w6ulIYet380OLunW1hRQrvUqRfbtDejvyLiGxeEC/lbFIjPW4jcmChoDbuGPLZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098979;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=EapT1RqJB4cczXq0iBLezjudrxv40qWVNv/gyg7blp8=;
	b=ajKZn8/0ke/kx/ehXWGZt+d+rcWAGaUkHMOTkDLEZK8W9h/SX/9Hb/FjN3TnTaFHZGnS
	 Jeqj/2ZqtFnyjXU6+r070bJJ+MtwfzM3Wn6osbWdDWgRL8OT/7V8EH7lCBbwcGxYe7cGH
	 KboXpTl/gwaC0eboMhROMAiLhvh7LJJ5ZfzSWhgnOWdm79jIojU/+A8Tzv9QjVj0q2/cB
	 TKl4ALuVZNxTgoQtQbVE3c4TfGDaXuokkOTxBWLWOONzXogqsQHmqYs9s0MW3LZj45No+
	 GjcWbBBdc3o9xZATTXS67TdrI+lGnlcNYX7iU2athEnT0SD/oM+i7eK3BKILV1q1gDw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798098979;
	bh=EapT1RqJB4cczXq0iBLezjudrxv40qWVNv/gyg7blp8=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=DbmAgpP3UTKi8pC1Y4X7F98xO56/YAvAPj4xpMAOSvX51PTTjJ9m1o7INKDO6VqPX
	 8t6//ga6hq/3ns5wXTa6Rd+HX7iOz0+HomGhR2Z4u5AOG2FD7NkUz23YA03yhvLu6N
	 Ae5cs7SLURT88ytBKoai8RVpQ9hoc3T5dg909NwTgv3Xaof6Z64XAh7vamW+2uB5g+
	 ZJKmQU+xZg/5LHBhVwkVGH/WfrMJFtOSSSqWOEEQ8OH5w4uzr1xlEB2FjX6ECUOjQa
	 N79ffkZATARBKVAhyhkKSdFfQTnI7sdF5UalIGH4e0UDJpx0DzJMtPEu0Mk2L4DFaV
	 pLbEJHTW4xz9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 536DB60B20;
	Thu, 24 Dec 2026 07:56:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 21D132F5
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 07:56:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 13D9180FBC
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 07:56:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OQwUxSYNLXtg for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 07:56:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D203980DBC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=hba1zW8S
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D203980DBC
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 07:56:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0AF27605C8;
 Thu, 24 Dec 2026 07:56:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A12FE1F000D9;
 Thu, 24 Dec 2026 07:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798098974;
 bh=EapT1RqJB4cczXq0iBLezjudrxv40qWVNv/gyg7blp8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hba1zW8SGw0gl4uYBIUztShk7HnsDIP4c9ElcnWMUJyolyGB0cDqwkQBhem0abMA8
 oFshnjT2yyULc55egQ08zGPsCqkc9XFQrxGDrxSb2NCqWIvtFDhF1PAQsddTxu76Hp
 7iBIH6ZCwpOy/9JLK+SgdzioFrCUd63NazTFE+zeAnW42s3OLur8Vzo22a2s9P3Z4+
 Llw+tyPUUWrquKMdy0TstQ+TxaMm7OMacL2CSwFYYzOtv56WzG0Vds8mAXd4PFuZEq
 1JmNFiXmH5H1rv692uVK/tSvLMJZ2XUbT0vzeS43H5ME0PAFPR7B7lkJpWBsaN+B1c
 ufl10z7COevZA==
Message-ID: <sashiko-outbox-287035@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net] ice: dpll: keep a valid lock status if the
 initial CGU read fails
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <179801254853.3139202.17831772822205131968@gmail.com>
References: <179801254853.3139202.17831772822205131968@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 07:56:14 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ice: ice_dpll_init_dpll() leaves prev_dpll_state 0, causing
  spurious notify
--

commit bd61b6f7b6d2ca6018b7f8c0b1374f6280fe4fc5
Author: Alex Guo <alexguo1023@gmail.com>

ice: dpll: keep a valid lock status if the initial CGU read fails

This commit initializes d->dpll_state to DPLL_LOCK_STATUS_UNLOCKED
before the initial ice_dpll_update_state() call in ice_dpll_init_dpll(),
so a failed admin queue read leaves a valid lock status for
dpll_device_register().

> diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.c b/drivers/net/ethe=
rnet/intel/ice/ice_dpll.c
> index a0667806862c2..8aaa6755f1da6 100644
> --- a/drivers/net/ethernet/intel/ice/ice_dpll.c
> +++ b/drivers/net/ethernet/intel/ice/ice_dpll.c
> @@ -4627,8 +4627,11 @@ ice_dpll_init_dpll(struct ice_pf *pf, struct ice_d=
pll *d, bool cgu,
> =20
>  		if (type =3D=3D DPLL_TYPE_PPS && ice_dpll_is_pps_phase_monitor(pf))
>  			ops =3D  &ice_dpll_pom_ops;
> -		if (cgu)
> +		if (cgu) {
> +			/* keep a valid status if the first read from FW fails */
> +			d->dpll_state =3D DPLL_LOCK_STATUS_UNLOCKED;
>  			ice_dpll_update_state(pf, d, true);
> +		}
>  		ret =3D dpll_device_register(d->dpll, type, ops, d);

[Severity: Medium]
Should d->prev_dpll_state also be synchronized with d->dpll_state here?

Leaving d->prev_dpll_state at 0 causes ice_dpll_notify_changes() on the
first ice_dpll_periodic_work() tick to emit a spurious
dpll_device_change_ntf(), even when the initial and first periodic CGU
reads both fail or return DPLL_LOCK_STATUS_UNLOCKED.

On the initial-read success path, if the CGU starts in
DPLL_LOCK_STATUS_LOCKED_HO_ACQ and loses lock before the first poll,
passing prev_dpll_state =3D=3D 0 to ice_get_cgu_state() also reports
DPLL_LOCK_STATUS_UNLOCKED instead of DPLL_LOCK_STATUS_HOLDOVER.

Setting d->prev_dpll_state =3D d->dpll_state after ice_dpll_update_state(),
matching ice_dpll_init_info_e825c(), avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179801254853.313920=
2.17831772822205131968@gmail.com?part=3D1
