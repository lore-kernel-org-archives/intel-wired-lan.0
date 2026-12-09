Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00DE606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 08:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=4X0KaEIu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrfzzH0e
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 82F754051F;
	Wed,  9 Dec 2026 08:09:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Qsngo4EZH6f; Wed,  9 Dec 2026 08:09:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4AE6540531
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796803785;
	b=VhiYIVto5o/Qmgf+h+2SCBJpiSbgMYa8qr33G+wlOu8NCjz1HoZvpu5ei/Zc7ap8fFO9
	 ATEnkBySi0zJBrrG0jf932aj1TANFAEUKxU/mMclj2S0LG9nSur7Dv5wo3hEFNqgr3fT6
	 VlhG7D9eXWrUnDXgFHjTvzoZHnoHJQvgg/N3GT3LBnHBbppFwupVdJJZcwMnRDDjCHsvL
	 BH2sMBHMQbgPGHv26rflVWFW4wAu48BQv7aJO4URp94Kk9UNRqf1bVBzIzbKVI0gCRwHr
	 Ie5wGgVQ93v1nzlvcm7Fj6ekhBc57X688LtXKB4nSWSy/vjLeQqqzcRT+If7Kq10nyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796803785;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=u/f3BqfaUPHmu5OWrei7SL/oPqVApsga0N/RwCq7dEY=;
	b=Pc7is7o/pcYeFhJ2QebUwhMbc5dVtTBWYTgscG9i/Xf8meuGLyhFHmy1JxJ0SV3zf0dw
	 jmMLRFr10n7ckFdyWRYxnFVHlkCR8MiUr40JOplzuT8+WzTj+eRX2Q491GtDA7VuG7DPu
	 U025R06H/wZLWpqJy4KH6+tooAhYOkf4ZLDMSg9XmS/glv4qJI9VsZpK5H6UWOopJZwB4
	 yyRBR+bK7UaruaQWc/FMprBbxgiyQAFjzMawYhGHXNgO5bIxmfOjicUg+yz/5wqm1Asp+
	 m7LsexfqUPNzAZfhVMd60SjjBrPX8mGJ3xctiuyIELrNCM4VcdaadV3qquf3z5VJURA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796803785;
	bh=u/f3BqfaUPHmu5OWrei7SL/oPqVApsga0N/RwCq7dEY=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=4X0KaEIu1hjQ8Ufb4Bt0uuSBNEDT0sHYQg5vW7FMm8MqyUyjgqsgamUrP/B0v/GAf
	 llrBc9XyBg6HQ/VOisdbzPDO1nOUswJjslpSyxPHeb0Qu1e/n8QB/MntpwHhjiJB5V
	 upoFzGa/AQBDJ8XaEPF/h+ZkQ0q/mbrHxuzcyOgyw1ykgbaKtLrLT9tUm/r9Nb/EJy
	 Hna/ch+GDvSFUwuMv57xt2HA9z3hLiYsZ3bAtLhCNiXZly/NGFwk/qClzQPd26jTZv
	 aCHeg1E9o8izBfZ4Z6vFcDmDO06PUnLOXzZohRIn6MxJHMwhczBRHcwhE+YtMMvdAa
	 foPFv5yQ5oJHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4AE6540531;
	Wed,  9 Dec 2026 08:09:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id EB89F1C6
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:09:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D173780ED8
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:09:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k5B7yS88KNDV for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 08:09:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B68C980DDA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=PrfzzH0e
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B68C980DDA
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 08:09:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6A4A060DFB;
 Wed,  9 Dec 2026 08:09:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F6281F0092B;
 Wed,  9 Dec 2026 08:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796803780;
 bh=u/f3BqfaUPHmu5OWrei7SL/oPqVApsga0N/RwCq7dEY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PrfzzH0e+VK8pq/zsT2cESxN0piZfRTxKAKFf/Yv092Y1vOfaNzmkOcLSwXN6nwN4
 +aw1THs48G7p8n81UuoKZvh9EcgQko1Tf4Q0tfbbzf5/ftF3C/pxbk+VQPcgQQxW3G
 H++RZ2IpIbHm8lKrdIyEM08YF5+O4TuFxAKnWLmRXqcr5Xb6xH3rtGacWoxt+Q/ZPC
 5buWbZzb/xqpzZcuQz4caostirExyG8OvLRrsDwswd+endmi90f4w/k8gRdRRXEpIm
 E/duJVImirrUhXQbOB7n7p1XP/j26pf1LtWXQiEqf04mHw5Zx67vyKpHcByDFaKRtE
 7Dr9Z5Eg91p0g==
Message-ID: <sashiko-outbox-258303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 2/2] ice: clear Flow Director entries before
 reset cleanup
To: "Aaron Ma" <aaron.ma@canonical.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261208080908.109246-2-aaron.ma@canonical.com>
References: <20261208080908.109246-1-aaron.ma@canonical.com>
 <20261208080908.109246-2-aaron.ma@canonical.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 08:09:39 +0000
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ice: missing reset guard on disable path in
  ice_vsi_manage_fdir()
- [Medium] ice: stale FDIR profiles after ice_init_fdir() error abort
  future resets
--

commit c7682a1aa1625e2a35f673cece2ad9da5471665d
Author: Aaron Ma <aaron.ma@canonical.com>

ice: clear Flow Director entries before reset cleanup

This commit frees VF Flow Director profiles and clears PF flow handles befo=
re
ice_clear_hw_tbls() during reset, serializes PF Flow Director updates and
replay with hw->fdir_fltr_lock, and fails PF rebuild if
ice_fdir_replay_flows() fails.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/driver=
s/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> index 8805f0efe9773..a2071b21d0a85 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c

[ ... ]

> @@ -1636,20 +1670,27 @@ void ice_fdir_del_all_fltrs(struct ice_vsi *vsi)
>   * ice_vsi_manage_fdir - turn on/off flow director
>   * @vsi: the VSI being changed
>   * @ena: boolean value indicating if this is an enable or disable request
> + *
> + * Return: 0 on success, -EBUSY if reset is in progress.
>   */
> -void ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena)
> +int ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena)
>  {
>  	struct ice_pf *pf =3D vsi->back;
>  	struct ice_hw *hw =3D &pf->hw;
>  	enum ice_fltr_ptype flow;
> +	int ret =3D 0;
> =20
> +	mutex_lock(&hw->fdir_fltr_lock);
>  	if (ena) {
> +		if (ice_is_reset_in_progress(pf->state)) {
> +			ret =3D -EBUSY;
> +			goto release_lock;
> +		}
>  		set_bit(ICE_FLAG_FD_ENA, pf->flags);
>  		ice_fdir_create_dflt_rules(pf);
> -		return;
> +		goto release_lock;
>  	}
> =20
> -	mutex_lock(&hw->fdir_fltr_lock);
>  	if (!test_and_clear_bit(ICE_FLAG_FD_ENA, pf->flags))
>  		goto release_lock;

[Severity: Medium]
Should the reset-in-progress check also guard the disable path when called
from ice_set_features()?

ice_set_features() checks ice_is_reset_in_progress() without
hw->fdir_fltr_lock before calling ice_vsi_manage_fdir(vsi, false).  If a PF
reset starts in that window while the PF netdev is administratively down,
ice_prepare_for_reset() -> ice_pf_dis_all_vsi() -> ice_dis_vsi() closes
ctrl_vsi without acquiring rtnl_lock() or hw->fdir_fltr_lock:

CPU0                              CPU1
ice_set_features()
  !ice_is_reset_in_progress()
                                  ice_prepare_for_reset()
                                    ...
                                    ice_dis_vsi(ctrl_vsi)
                                      ice_free_tx_ring()
                                        devm_kfree(..., tx_buf)
                                        tx_ring->tx_buf =3D NULL
  ice_vsi_manage_fdir(..., false)
    lock(&hw->fdir_fltr_lock)
    ice_fdir_del_all_fltrs()
      ice_prgm_fdir_fltr()
        tx_ring->tx_buf[...]      <-- NULL deref / use-after-free

Without this check, ice_vsi_manage_fdir(vsi, false) also returns 0 during
reset, contradicting its new Return kernel-doc.  Because ice_deinit_fdir()
also calls ice_vsi_manage_fdir(vsi, false) during teardown where cleanup mu=
st
proceed even if a reset bit is set, the runtime feature-toggle path should
reject reset-in-progress for both enable and disable while keeping forced
teardown separate.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 14934e6a2d8bb..b5c5dc629253c 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -4407,16 +4415,18 @@ static int ice_init_fdir(struct ice_pf *pf)
>  		goto err_vsi_open;
>  	}
> =20
> -	mutex_init(&pf->hw.fdir_fltr_lock);
> -
> +	mutex_lock(&pf->hw.fdir_fltr_lock);
>  	err =3D ice_fdir_create_dflt_rules(pf);
> -	if (err)
> +	if (err) {
> +		ice_fdir_release_flows(&pf->hw);
>  		goto err_fdir_rule;
> +	}
> +	mutex_unlock(&pf->hw.fdir_fltr_lock);
> =20
>  	return 0;
> =20
>  err_fdir_rule:
> -	ice_fdir_release_flows(&pf->hw);
> +	mutex_unlock(&pf->hw.fdir_fltr_lock);
>  	ice_vsi_close(ctrl_vsi);
>  err_vsi_open:
>  	ice_vsi_release(ctrl_vsi);

[Severity: Medium]
Can a partial failure in ice_fdir_create_dflt_rules() leave stale Flow
Director profiles in hw->fdir_prof that abort future resets?

ice_set_pf_caps() sets ICE_FLAG_FD_ENA, and ice_init_features() treats an
ice_init_fdir() failure as non-fatal without clearing ICE_FLAG_FD_ENA.  If
ice_fdir_create_dflt_rules() fails after adding at least one default rule,
ice_fdir_release_flows() only erases HW entries and leaves prof->fdir_seg[],
prof->vsi_h[] (referencing ctrl_vsi->idx), and prof->cnt populated before
ctrl_vsi is destroyed and pf->ctrl_vsi_idx is set to ICE_NO_VSI.

On any later PF reset or suspend/resume, ice_rebuild() sees ICE_FLAG_FD_ENA
still set and calls ice_fdir_replay_flows(), where ice_flow_add_entry() fai=
ls
with -EINVAL on the freed ctrl_vsi->idx.  With this patch propagating replay
errors to err_vsi_rebuild, that aborts ice_rebuild() and marks
ICE_RESET_FAILED and ICE_NEEDS_RESTART, wedging the NIC until driver reload.

In addition, because pf->ctrl_vsi_idx is ICE_NO_VSI, ice_deinit_fdir()
returns early on unload and leaks the preserved prof->fdir_seg[] allocations
across ice_unload() or devlink reload.  The error path in ice_init_fdir()
should fully remove partially created profiles (freeing prof->fdir_seg[],
zeroing vsi_h[], and resetting cnt as in ice_fdir_rem_flow()) and clear
ICE_FLAG_FD_ENA.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208080908.1092=
46-1-aaron.ma@canonical.com?part=3D2
