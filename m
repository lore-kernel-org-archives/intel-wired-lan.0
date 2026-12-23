Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2DB606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 13:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LCLYYbdD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9Sc68Gn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4020080EE7;
	Wed, 23 Dec 2026 13:06:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NueR39HKzgQ9; Wed, 23 Dec 2026 13:05:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5FD8A80F07
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798031159;
	b=NzkMHf2d9Hhbd3XE1CvIMOilxV8CtvGatBncCMOQaWwk/djlUxQNHfbdxQmPKgfrvIgh
	 R92FdFhXu1RM/IJs5V0pFK7S+BiJEMZpKoDxmGYvalsNVeCqWsmqxTKRVEWXPxw8S64ut
	 g51CQGwtf0GRPBgWGhPtXA9uCoo/41kkJ697tF4TFuWQ+xr1NML8cifoEnDY98mFkOwSN
	 Ui3xW2YePWgo8batoRey1FOS19cVARuzalrx3DRkw8O+0UU3xnAwCvbPOojYCWOwFceDX
	 Zl55i6mJfNy7x3q8nEiGGkLhNVsxDy3d7o0gJj6s2HP/lmYzxYiMwcNW0HuTkl8nn/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798031159;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=d25W4n6Lb4MgytgdpKM+gyQm/Q2Ccj/d1UNhVpTbvKE=;
	b=FShYTGusW8MiIjsdDyF5Td7YGk+4sqyw5pA7+ZfzepO+rI+m3Vf0pIRCcEn1kWlQoiQR
	 qI3vppkS0OUnBwHvnROBd7VHgqTLJFj2WKuWEelXRRsdklDB+jBwbuRzx02Fx6M7SIfHl
	 I3chmx1muks9hupmGX/YnzNmCvfVur2uaH+ZhUIih5SCok8wuJMIuuFGYpqAHTktAAh40
	 ocJFovQSJW9trBglQRKyzaa0HaIyGUvzVNsr9zn8DzKZe1R6pKNTWuBJZPDM+fCHx5m0Y
	 98u/7hP0L2qXI7g8TZ/pb2Lre7qtDxw09cJM6MdgGnb8Cl//q1FEMUUHVcxQT9zuSoA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798031159;
	bh=d25W4n6Lb4MgytgdpKM+gyQm/Q2Ccj/d1UNhVpTbvKE=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=LCLYYbdD+XM6sjt1zs4mLsJr54s5fjM3JiEEwe1j8hb+4waCCqAwxElda64zAhGW7
	 gPHwQyckMD3vMYaFXFzBn1XRsE31OV2fjia4jh6isArF7dpucHi9Z9H58GT9HqfSNf
	 ekB9FYKHnrdq5NdRkiB3YFkX44W/sVV0q1t0mvuJyPH1jNUtzEtbmGvmsQa7O6X02d
	 eZDOO7zhE20J5Yw3GhfnZHi22JUCbTFMcgR3vIYQvBSpWE3/V98yVlyJFeEAHYBtsH
	 R3Gt2LdoJeNUK/C+3ml5SCHiDF9kr/WiDidbStWw/si+58uiJjb3h1sj9ZEGm9OhuI
	 kBbxu9yABh0DQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5FD8A80F07;
	Wed, 23 Dec 2026 13:05:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id ACF481A6
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 13:05:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9E4A0402E0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 13:05:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id weIXrgsawnBT for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 13:05:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A331840198
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Z9Sc68Gn
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A331840198
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 13:05:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8E2D440BDC;
 Wed, 23 Dec 2026 13:05:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ED0F1F000DB;
 Wed, 23 Dec 2026 13:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798031155;
 bh=d25W4n6Lb4MgytgdpKM+gyQm/Q2Ccj/d1UNhVpTbvKE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Z9Sc68GnJSk/15mGuQKaUTUAOCZ6Mow5HrcZi+sn4SedYxqSaGWTcO87naWSuBTQx
 EMlUXOykBTktsUlIO4iHXM4SnjnegQzeW81k9FMaDxQ4MlPbRpZvf6XP6DDGMEyLmc
 GpNmmwKseooombNKkUQzeOgPeDKx6bW+q7/piSt4JhffbxsWy/TeB0wj+wg+zqqB/o
 m7BgLyg4DALgFRK7XhhpRUnVE99QJ/+HOEJPIn1HJotap+hLYnLQv/yPQ5jjDT6+Gt
 7si5VOBY2F2rRfUqEmwVKStow2Q9LY9dCue0tL+FjQ0S3n384rUmiKW3DNB3/A5ynx
 eSWNhOMm4CCoQ==
Message-ID: <sashiko-outbox-286209@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ice: cancel FDIR program timer on VF exit
To: "Aleksandr Loktionov" <aleksandr.loktionov@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261223125359.329471-1-aleksandr.loktionov@intel.com>
References: <20261223125359.329471-1-aleksandr.loktionov@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 13:05:55 +0000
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
- [High] ice: wrong teardown order and missing ctx_done clear in
  ice_vf_fdir_exit()
--

commit da160c5eb217cad0a7311018794047c6b1b5e1c5
Author: Aleksandr Loktionov <aleksandr.loktionov@intel.com>

ice: cancel FDIR program timer on VF exit

This commit moves rx_tmr setup out of ice_vc_fdir_set_irq_ctx() into a
one-time initialization in ice_vf_fdir_init(), cancels the timer and clears
ctx_irq.flags in ice_vf_fdir_exit(), and downgrades the stale-interrupt
WARN_ON_ONCE() to dev_dbg().

> diff --git a/drivers/net/ethernet/intel/ice/virt/fdir.c b/drivers/net/eth=
ernet/intel/ice/virt/fdir.c
> index aeddb91528224..6372cc89d243c 100644
> --- a/drivers/net/ethernet/intel/ice/virt/fdir.c
> +++ b/drivers/net/ethernet/intel/ice/virt/fdir.c

[ ... ]

> @@ -2425,6 +2430,14 @@ void ice_vf_fdir_init(struct ice_vf *vf)
>   */
>  void ice_vf_fdir_exit(struct ice_vf *vf)
>  {
> +	unsigned long flags;
> +
> +	timer_delete_sync(&vf->fdir.ctx_irq.rx_tmr);
> +
> +	spin_lock_irqsave(&vf->fdir.ctx_lock, flags);
> +	vf->fdir.ctx_irq.flags &=3D ~ICE_VF_FDIR_CTX_VALID;
> +	spin_unlock_irqrestore(&vf->fdir.ctx_lock, flags);
> +
>  	ice_vc_fdir_flush_entry(vf);
>  	idr_destroy(&vf->fdir.fdir_rule_idr);
>  	ice_vc_fdir_rem_prof_all(vf);

[Severity: High]
Can this teardown order leave ctx_done pointing at a freed conf while
ice_flush_fdir_ctx() is running?

ice_reset_vf() calls ice_vf_fdir_exit() before ice_vf_ctrl_vsi_release(), so
ctrl_vsi interrupts are still active.  Deleting rx_tmr before clearing
ctx_irq.flags leaves a window where ice_vc_fdir_irq_handler() still sees
ctx_irq valid, promotes conf to ctx_done, and logs a spurious error:

CPU0                            CPU1
ice_reset_vf()
  ice_vf_fdir_exit()
    timer_delete_sync(rx_tmr)
                                ice_vc_fdir_irq_handler()
                                  lock(&fdir->ctx_lock)
                                  promote ctx_irq to ctx_done
                                  unlock(&fdir->ctx_lock)
                                  timer_delete(rx_tmr) -> 0
                                  ice_service_task_schedule()
    lock(&fdir->ctx_lock)
    clear ctx_irq.flags
    unlock(&fdir->ctx_lock)
    ice_vc_fdir_flush_entry()
      devm_kfree(conf)
                                ice_flush_fdir_ctx()
                                  sees ctx_done valid
                                  accesses conf  <-- use-after-free

The same promotion happens if ice_vf_fdir_timer() is already running when
timer_delete_sync() waits for it, and ice_vf_fdir_exit() never clears
ctx_done.flags.

Because ice_reset_vf() does not hold pf->vfs.table_lock while
ice_flush_fdir_ctx() does not hold vf->cfg_lock, a concurrent
ice_flush_fdir_ctx() can dereference or double free conf after
ice_vc_fdir_flush_entry() frees it, or access the destroyed fdir_rule_idr.

Clearing ctx_irq.flags and ctx_done.flags under ctx_lock before
timer_delete_sync() and synchronizing against ice_flush_fdir_ctx() would
avoid the race.  If ctx_irq.flags is cleared first, ice_vf_fdir_timer() will
also need its WARN_ON_ONCE(1) relaxed to match ice_vc_fdir_irq_handler().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223125359.3294=
71-1-aleksandr.loktionov@intel.com?part=3D1
