Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62B8606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=h6gILBQy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLsRIpnC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C266A60DA5;
	Tue, 15 Dec 2026 19:28:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o5HxHgGedu1p; Tue, 15 Dec 2026 19:28:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EB77660D91
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797362907;
	b=qP9iO4LWhd/vc8MDruCqgoU04ts1sF6P8yIVBfN5+v580ff2Xgsdnb9d7K7pu2ThGs2V
	 Ams2Md69hhKZhN7IqXCssYViLgsP3zww9PU870aj6/rczvLB6TAS0CiZ3VFKHE0tmUcoS
	 1+McQPcjXnJaTDV4bni6rTaLjIlKFq4tbG1aEfcDwRpMgnxeTlt2NqVExq6VNOrQpFYqJ
	 KYNt1Jp0QQPLZCgWDk9895WuasGnmvptjFRM0IHvSIitrJoGtfB+tTfmr0TY80QAZPz2r
	 HIq7G+Z5DzxUhEK2JbK3tS6u7CJfXtXaCKHxK7uvSJF5EdZfeUaiGARIe5vbOYV/CUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362907;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=HkRU3+xb0DZQHW7f6RVyZqSmHGNSGNTP45f2aB2yQqc=;
	b=cPGhhyxLgYNz7dLNn0TJQZdEuEFrzuLYiI3JNMxfBHLIbayR9xjrqvrrJyK5WbI8ngjT
	 wP425kHPa8Tqs5HNWjkAO88gua6ReT4OCOY75DcduLhBl8ZrQ/igKeTh9qa1F0ETSSt+y
	 Az3PUjt0el+mlW15RXQrj+rp+dJYobXfV9bndQRUlVLm6sD4y7vzC9Yp7jwPb1D87Fdu9
	 NL3+7+mKnb2jIaIssl+Mm9GTQnGTTW5dWSpp+eKgF8XPvnmCuZvQhp3DR96/4jQ1B2516
	 MttwuLXhYEjOxIz85Z1QGNDYcCEgRzi8AQqNgD8024t5LkyHfG/3NvMfVl0qO7CATPg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797362907;
	bh=HkRU3+xb0DZQHW7f6RVyZqSmHGNSGNTP45f2aB2yQqc=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=h6gILBQyjM3Ep/pIBz77aSyCYE72FuzTiTvHshGvTwfOAAvuPm4KEKgIT40ZWqGjT
	 xP0nBX4gbP3KT3HQElJe4ZxWrj3RadYl1s6R9cwAOnBPykpKCltlEZ6bugXlhogWgO
	 dICH0kUnsyovLq6e9X9Fw70bXYtqXVe6Ryz0m0O2nfAMxRFVVrBag8C/+YfiUl0BxD
	 RtzgC4ZhRLIChxLrhekW+vrBbe1bc0S7RlcZ0IWgHFRLWwRxXXyJwm0XofIp6Z7ZRQ
	 uLpAPdJxJgHi+bryHGfLuFCeHFZLtG86J9uUpiZd8CKEmZjV9HDSX1bQNYjLpttOoE
	 bKdCRyz0DpdzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB77660D91;
	Tue, 15 Dec 2026 19:28:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D49221BF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:28:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D1A7440B96
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:28:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UtAK4l2I1QZZ for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:28:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E234E40B7C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=XLsRIpnC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E234E40B7C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:28:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A9F02443F1;
 Tue, 15 Dec 2026 19:28:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 784E31F00936;
 Tue, 15 Dec 2026 19:28:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797362903;
 bh=HkRU3+xb0DZQHW7f6RVyZqSmHGNSGNTP45f2aB2yQqc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=XLsRIpnC0GOBq1DfyUuBAMruIWCqQWbjKOa/sZfyWvHkXkXYR29AH0ZL3TCpp2LCS
 jsRDLIMzdd3BHYWrAQu4d9LXRhUJKpHfQb7CLk7jcJistinERemZjJJ2417PWS/i2r
 cFaLaNGq7FSYYnvG+l1a5refFgbJiMjj8wVLCPLiHXCMy5dhKJvkYvDLYNNubuaX1t
 jWI0Joy29VZyLBm8Q5zkfvz5dtF7J8RSb0lIRosrlgBugGwjZdvjgsD7TirbAoqZDQ
 pNE9m5cH8UvYyBoaSq+pPwyfYku19yT9mMdkLikuQGlSSfIy74WwJTxd2kfM22JrCR
 ag5zWVbDROGxw==
Message-ID: <sashiko-outbox-271335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v6 01/13] ice: fix aRFS being disabled by a
 rejected ntuple rule
To: "Marcin Szycik" <marcin.szycik@linux.intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261215191529.23032-2-marcin.szycik@linux.intel.com>
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
 <20261215191529.23032-2-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:28:23 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ice: stale fdir_perfect_fltr bit when
  ice_fdir_set_hw_fltr_rule() fails
- [Medium] ice: TOCTOU race between delayed assign_bit() on
  fdir_perfect_fltr and aRFS
--

commit 1a8a1f06efcd731334a237c19dc187897a986ee2
Author: Marcin Szycik <marcin.szycik@linux.intel.com>

ice: fix aRFS being disabled by a rejected ntuple rule

This commit defers programming the Flow Director input set in
ice_add_ntuple_ethtool() until after the location, capacity, and duplicate
checks under fdir_fltr_lock, and moves the fdir_perfect_fltr update in
ice_cfg_fdir_xtrct_seq() after ice_fdir_set_hw_fltr_rule() succeeds or
returns -EEXIST.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/driver=
s/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> index 8805f0efe9773..d90d9f53f39a4 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> @@ -1390,18 +1390,20 @@ ice_cfg_fdir_xtrct_seq(struct ice_pf *pf, struct =
ethtool_rx_flow_spec *fsp,
> =20
>  	fltr_idx =3D ice_ethtool_flow_to_fltr(fsp->flow_type & ~FLOW_EXT);
> =20
> -	assign_bit(fltr_idx, hw->fdir_perfect_fltr, perfect_filter);
> -
>  	/* add filter for outer headers */
>  	ret =3D ice_fdir_set_hw_fltr_rule(pf, seg, fltr_idx,
>  					ICE_FD_HW_SEG_NON_TUN);
> +	if (ret && ret !=3D -EEXIST) {
> +		/* could not write filter, free memory */
> +		goto err_exit;
> +	}
> +
> +	assign_bit(fltr_idx, hw->fdir_perfect_fltr, perfect_filter);

[Severity: Medium]
Can jumping to err_exit here leave hw->fdir_perfect_fltr stale when
ice_fdir_set_hw_fltr_rule() fails after removing the old profile?

When replacing a default 4-tuple profile with a non-perfect rule,
ice_fdir_set_hw_fltr_rule() erases the old profile via ice_fdir_rem_flow()
before calling ice_flow_add_prof() and ice_flow_add_entry().  If either
fails, no hardware profile remains, but fdir_perfect_fltr stays set.

aRFS then keeps submitting 4-tuple rules against a nonexistent hardware
profile, while ice_fdir_do_rem_flow() skips recreating the default
profile.  Clearing the bit in ice_fdir_rem_flow() when blk is ICE_BLK_FD
would keep the bitmap in sync with hardware.

[Severity: Medium]
Does delaying assign_bit() until after ice_fdir_set_hw_fltr_rule() open a
race with aRFS while the hardware profile is being replaced?

ice_rx_flow_steer() reads hw->fdir_perfect_fltr locklessly in softirq
context, and ice_sync_arfs_fltrs() programs queued entries without taking
hw->fdir_fltr_lock or re-checking fdir_perfect_fltr.  Keeping the bit set
across the sleeping AdminQ calls in ice_fdir_set_hw_fltr_rule() allows:

CPU0                                CPU1
ice_cfg_fdir_xtrct_seq()
  ice_fdir_set_hw_fltr_rule()
    ice_is_arfs_using_perfect_flow()
      /* false */
    ice_fdir_rem_flow()
    ice_flow_add_prof()
      /* installs non-perfect prof */
                                    <softirq>
                                    ice_rx_flow_steer()
                                      ice_arfs_is_perfect_flow_set()
                                        /* still true; queues entry */
                                    ice_service_task()
                                      ice_sync_arfs_fltrs()
                                        ice_arfs_add_flow_rules()
                                          ice_fdir_write_fltr()
                                            <-- writes to non-perfect prof
  assign_bit(..., false)

This programs a 4-tuple aRFS entry against the reduced input set,
mis-steering all traffic matching that reduced key to the aRFS queue and
leaving the active aRFS counter non-zero after fdir_perfect_fltr is
cleared.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215191529.2303=
2-1-marcin.szycik@linux.intel.com?part=3D1
