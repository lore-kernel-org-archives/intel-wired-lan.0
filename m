Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B51DF606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 01:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BRpyhcnp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjXRV5Dn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 83A2140F5B;
	Thu, 17 Dec 2026 01:30:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LXErttEH2we0; Thu, 17 Dec 2026 01:30:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 67B1A40F60
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797471030;
	b=qGWMTLvw9tSJz44q5rFRnskytm1SdewDNa2ExjnBf6NosCP3s/2Hhshn/I190yLtWHX0
	 ggEZUok+cSXdVfQZw4KJYVTKP8ZIRC2hHokrW9WmLnmM9SG+IcvROlJglxM6oItX21Nw8
	 4YMHogZXHExUjBeYLjq2Yd20ot/ZG5H2qchk2N6lf9EAd9ChLjTB9VGUhSeCilDGxy0c6
	 RGyZ1aD949On0hCR/hsL+zsgv0ytlTYNYc+y+AnZvgPjO6VpRXGhp3c7W6Blr4ex5bWOX
	 k5t5gyCp2yuecAdqMugyQygRBZdx+lOQalpdyA0XB5//QxRhNWLX7a3fpP6g0OATXag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797471030;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=uy00+ii8YvRzVXlJUNoZoPDMO0ejafy7oO8VhU3wmnI=;
	b=egJ8njlqWicz0N+fo4sRMqJuQbKT5g5G84yr2O4Pjnrv2AS4/cdi4wkx0tAyy8szeg2/
	 50gvg5m5KuoaLwQ+pFUiqNH8LkZJzzJkngZo+emeJ2ZbdHsV0B/GwHcXDkQB3mBJPIGeD
	 gbzS0dGzKh1sT8Wo33bd65sStRYblF8mM/7f/EK/wkpvbKVxxs8O4l77QpT6BnnBczMfR
	 Ir8keo0qbXZnsecqD+Eg6sXPOiVbFcfOHKjAEgtS3C3CRHFYlwob0ZXr2IDYv9JSBwika
	 wcR+THE+JUDh+gm5wVAUm4tjrAtEwfNTg2KJyCaG7H2QRV0XXyRGPAipdfIg/9eLj0Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797471030;
	bh=uy00+ii8YvRzVXlJUNoZoPDMO0ejafy7oO8VhU3wmnI=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=BRpyhcnpw0oM+uGCS+6qXU9+C1EOmG+sEhZHkcMOHi/tjRTjXqlaR438DcqKqbXO+
	 GdgIL3P7Kywe8Jy7IEsbl+RISpgBbN8wIaVJ4PFYuZJVrEKC48wcwww9za+uOsOqim
	 I37N8LM+ly4flcetZZU3AjyEFW0fEbl7VJxQHqtBjt4+p85acVdRmC2mRblzOdMZK4
	 wsRys0EGJ2Q78nB5pyH5wWh83bgEDASjz8wuPMuBLji4zttHtr4GqT1Nk5ZNlvxbQQ
	 jr/6nh+qZwzAI5hFN9ZbTDIKLJ92XgbjuCFmDMOo/JDQiYc+T/CI+10voagXC/2yEz
	 zMRnGOFIPdoGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 67B1A40F60;
	Thu, 17 Dec 2026 01:30:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A158F1BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:30:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 92EEF406BA
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:30:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zMktzsvwSaun for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 01:30:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 59B2C40111
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=MjXRV5Dn
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 59B2C40111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:30:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 762FC413C9;
 Thu, 17 Dec 2026 01:30:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F481F00936;
 Thu, 17 Dec 2026 01:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797471026;
 bh=uy00+ii8YvRzVXlJUNoZoPDMO0ejafy7oO8VhU3wmnI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MjXRV5Dn9bcmPy575Al4Id6OwhLVWO/vD66cXDhzIV4fCEZUPZb6jT/mAPhOanWzL
 gmmAXTpFCF0XoImn4ihSAwZ9y5Y0Iy1MTV83fw16QvTHUJs7tu+2ZcLTHDAv/kUxe9
 kWtYGroly9uxHHnXJre2zEBEHsBZNy/LQxc5WhD0ceVsNtQjs6clQW0VUW1GJ6p17T
 ycq71TdUIDa9/R4fcpffwtByYmOaB72oeUGxqjz2YmE4VewUZOfUMoLjrHbjWxh5xF
 QgezYmW3iefizX5MGLyq6+ClInEVHmUxS+eP5rBVbQNMvwPvOto/t2fUEipHgCw4ed
 pjsCJIbX9/UgA==
Message-ID: <sashiko-outbox-274316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v6 2/6] ice: fix removal of PTP timestamp
 tracker during reset
To: "Jacob Keller" <jacob.e.keller@intel.com>,
 "Intel Wired LAN" <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <20261216-jk-e825-e830-timecounter-v6-2-0ec1a718cb8a@intel.com>
References: <20261216-jk-e825-e830-timecounter-v6-0-0ec1a718cb8a@intel.com>
 <20261216-jk-e825-e830-timecounter-v6-2-0ec1a718cb8a@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 01:30:25 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ice: E810 LL_TS reset race strands
  ATQBAL_FLAGS_INTR_IN_PROGRESS and hangs
- [Medium] ice: active Tx tracker in ICE_PTP_ERROR causes TSYN_TX IRQ
  storm and SKB pin
- [Medium] ice: cross-PF reset race and lockless TOCTOU in
  ice_ptp_flush_tx_tracker()
- [Medium] ice: stale E810 cached_tstamp across reset drops or corrupts
  Tx timestamps
- [Medium] ice: pending Tx timestamp SKBs pinned indefinitely on failed
  reset/rebuild
- [Medium] ice: missing synchronize_irq() in ice_ptp_prepare_for_reset()
- [Medium] ice: unflushed Tx tracker causes IRQ storm on non-owner
  E830/E810 reset
--

commit 4023dab799cf58a6a4bce7719638b79f8e595b14
Author: Jacob Keller <jacob.e.keller@intel.com>

ice: fix removal of PTP timestamp tracker during reset

This commit removes the ice_ptp_release_tx_tracker() call from
ice_ptp_prepare_for_reset() so the Tx timestamp tracker remains allocated
across CORE, GLOBAL, and EMP resets.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ether=
net/intel/ice/ice_ptp.c
> index 29f4e91c65f03..73c4a58181415 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
> @@ -3121,8 +3121,6 @@ void ice_ptp_prepare_for_reset(struct ice_pf *pf, e=
num ice_reset_req reset_type)
>  	if (ice_pf_src_tmr_owned(pf) && hw->mac_type =3D=3D ICE_MAC_GENERIC_3K_=
E825)
>  		ice_ptp_prepare_rebuild_sec(pf, false, reset_type);
> =20
> -	ice_ptp_release_tx_tracker(pf, &pf->ptp.port.tx);
> -
>  	/* Disable periodic outputs */
>  	ice_ptp_disable_all_perout(pf);
> =20

[Severity: High]
On E810 devices using low-latency Tx timestamp interrupts (ts_ll_int_read),
can leaving tx->init set and tx->in_use populated across reset strand
ATQBAL_FLAGS_INTR_IN_PROGRESS and permanently deadlock pf->serv_task during
rebuild?

kworker (serv_task)               <hardirq> (ll_ts_irq)
ice_prepare_for_reset()
  ice_ptp_prepare_for_reset()
                                  ice_ll_ts_intr()
                                    if (tx->init)
                                      ice_ptp_req_tx_single_tstamp()
                                        atqbal_flags |=3D INTR_IN_PROGRESS
  ice_reset()                     (FW reset drops completion IRQ)
ice_rebuild()
  ice_ptp_rebuild_owner()
    ice_ptp_flush_all_tx_tracker()
      ice_read_phy_tstamp_ll_e810()
        wait_event_interruptible_locked_irq(...)  <-- hangs forever

Neither ice_prepare_for_reset() nor ice_ptp_disable_timestamp_mode() disabl=
es
PFINT_SB_CTL or synchronizes pf->ll_ts_irq.virq, and ice_ll_ts_intr() checks
only tx->init before chaining another REG_LL_PROXY_H read. Because
ATQBAL_FLAGS_INTR_IN_PROGRESS is never cleared on reset, the unbounded wait
in ice_read_phy_tstamp_ll_e810() (or ice_ptp_prep_phy_incval_ll_e810() while
holding ice_hw_to_ptp_lock()) permanently wedges serv_task and blocks
recovery and module unload.

Disabling PFINT_SB_CTL, synchronizing pf->ll_ts_irq.virq, and clearing
ATQBAL_FLAGS_INTR_IN_PROGRESS during reset preparation would avoid stranding
the flag.

[Severity: Medium]
Can leaving tx->init set and tx->in_use unflushed cause an infinite
PFINT_OICR_TSYN_TX_M interrupt storm and pin SKBs when
ice_ptp_rebuild_owner() fails?

If ice_ptp_rebuild_owner() returns an error, ice_ptp_rebuild() transitions =
to
ICE_PTP_ERROR and returns void, and ice_rebuild() still re-attaches the
netdev and calls ice_ptp_restore_timestamp_mode(). Because
ice_ptp_is_tx_tracker_up() checks only tx->init && !tx->disabled,
ice_tstamp() -> ice_ptp_request_ts() keeps accepting SKBTX_HW_TSTAMP packets
into tx->in_use even in ICE_PTP_ERROR.

When the interrupt fires, ice_misc_intr_thread_fn() calls
ice_ptp_process_ts(), which returns early when ptp->state !=3D ICE_PTP_READY
without draining or timing out tx->in_use. ice_ptp_tx_tstamps_pending() then
sees tx->in_use non-empty and re-triggers PFINT_OICR_TSYN_TX_M in an infini=
te
loop, saturating a CPU and pinning up to tx->len SKBs until driver unload.

On E810 LL_TS devices, ice_ptp_ts_irq() and ice_ll_ts_intr() also check only
tx->init and continue issuing REG_LL_PROXY_H firmware proxy reads against t=
he
failed PHC.

[Severity: Medium]
Without a per-PF flush in ice_ptp_prepare_for_reset(), can
ice_ptp_flush_all_tx_tracker() on the clock-owner PF race with a secondary =
PF
that has already finished ice_rebuild()?

CPU0 (owner PF serv_task)         CPU1 (secondary PF serv_task)
ice_rebuild()                     ice_rebuild()
  ice_ptp_rebuild()                 ice_ptp_rebuild()
    ice_ptp_rebuild_owner()           ptp->state =3D ICE_PTP_READY
      ice_ptp_init_phc()            netif_device_attach()
      ...                           ice_ptp_restore_timestamp_mode()
                                    ice_ptp_request_ts()  (new SKB)
      ice_ptp_flush_all_tx_tracker()
        ice_ptp_flush_tx_tracker()
          ice_clear_phy_tstamp()    <-- races outside tx->lock
          tx->tstamps[idx].skb =3D NULL  <-- drops post-reset SKB

Each PF runs ice_reset_subtask() independently, and secondary PFs bypass
ice_ptp_rebuild_owner() and resume Tx timestamping before the owner finishes
PHC initialization. ice_ptp_flush_tx_tracker() clears PHY registers outside
tx->lock and increments pf->ptp.tx_hwtstamp_flushed unlocked, so it can wipe
valid post-reset timestamps and SKBs on secondary PFs, race with concurrent
PHY accesses, and miscount tx_hwtstamp_flushed.

Flushing each PF's own tracker in ice_ptp_prepare_for_reset() after
ice_pf_dis_all_vsi() stops Tx queues would avoid relying on an unsynchroniz=
ed
cross-PF flush during rebuild.

[Severity: Medium]
Since tx->tstamps is now preserved across reset, does
ice_ptp_flush_tx_tracker() leave stale cached_tstamp values on E810 after
clearing the PHY timestamp registers to zero?

E810 has no ready bitmap (tx->has_ready_bitmap =3D=3D 0) and compares newly=
 read
registers against tx->tstamps[idx].cached_tstamp. During rebuild,
ice_ptp_flush_tx_tracker() calls ice_clear_phy_tstamp_e810(), which writes 0
to the PHY timestamp bank registers, without resetting cached_tstamp to 0.

When a post-reset Tx packet using that slot is polled before hardware
captures the new timestamp, the zeroed register mismatches the stale
cached_tstamp. In ts_ll_read mode (where ice_read_phy_tstamp_ll_e810() ORs
TS_VALID) and ts_ll_int_read mode (where ice_ptp_complete_tx_single_tstamp()
has no valid-bit check), this delivers a bogus extended timestamp to
userspace; in SBQ mode, ice_ptp_process_tx_tstamp() drops the valid timesta=
mp
prematurely.

[Severity: Medium]
If a CORE, GLOBAL, or EMP reset fails before ice_ptp_flush_all_tx_tracker()
runs, do pending Tx timestamp SKBs remain pinned indefinitely?

With ice_ptp_release_tx_tracker() removed from ice_ptp_prepare_for_reset(),
ice_ptp_flush_all_tx_tracker() in ice_ptp_rebuild_owner() is the only
reset-time flush. If ice_reset() fails, ice_rebuild() aborts early, or
ice_ptp_rebuild_owner() fails in ice_ptp_init_phc(), the flush is skipped
while ptp->state stays ICE_PTP_RESETTING or ICE_PTP_ERROR.

Because ice_ptp_process_ts() returns immediately when ptp->state !=3D
ICE_PTP_READY, the 2-second timeout cleanup never runs, leaving up to tx->l=
en
SKBs and their sk_wmem_alloc references pinned on the owner PF and E822/E825
secondary PFs until driver unload.

[Severity: Medium]
Removing ice_ptp_release_tx_tracker() also drops
synchronize_irq(pf->oicr_irq.virq) after ptp->state =3D ICE_PTP_RESETTING a=
nd
ice_ptp_disable_timestamp_mode(); can an in-flight OICR interrupt now race
with reset teardown?

CPU0 (serv_task)                  CPU1 (<hardirq> / irq thread)
ice_prepare_for_reset()
  synchronize_irq(oicr_irq)
  ice_pf_dis_all_vsi()            ice_misc_intr()
                                    (OICR TSYN_TX still enabled)
  ice_ptp_prepare_for_reset()
    ptp->state =3D ICE_PTP_RESETTING
    ice_ptp_disable_timestamp_mode()
    wr32(GLTSYN_ENA, ...)         ice_misc_intr_thread_fn()
  ice_shutdown_all_ctrlq()          ice_irq_dynamic_ena()
  ice_reset()                       ice_ptp_tx_tstamps_pending()
                                      <-- races with ctrlq/reset

The only remaining synchronize_irq(pf->oicr_irq.virq) in
ice_prepare_for_reset() runs before sleeping teardown steps while
PFINT_OICR_TSYN_TX_M is still enabled and ptp->state is still ICE_PTP_READY.
An OICR interrupt arriving in that window can run concurrently with disabli=
ng
GLTSYN_ENA, ice_shutdown_all_ctrlq(), and ice_reset(), re-enabling OICR
interrupts or accessing PFINT_OICR and PHY registers during reset.

[Severity: Medium]
On multi-port E830 and non-LL_TS E810 devices, can an unflushed tx->in_use
bitmap trigger a tight interrupt storm on a non-owner PF that rebuilds befo=
re
the clock-owner PF?

A non-owner PF skips ice_ptp_rebuild_owner(), sets ptp->state =3D
ICE_PTP_READY, restores link_up, and calls ice_ptp_restore_timestamp_mode(),
which software-triggers PFINT_OICR_TSYN_TX_M while pre-reset bits remain set
in tx->in_use.

On E830, ice_ptp_ts_irq() runs in hardirq context. Because hardware reset
cleared tstamp_ready, ice_ptp_process_tx_tstamp() skips the stale slot until
the 2-second timeout expires, and ice_ptp_ts_irq() immediately re-triggers
PFINT_OICR_TSYN_TX_M before ice_misc_intr() re-enables the interrupt with
ICE_ITR_NONE. This monopolizes the CPU in a back-to-back hardirq loop for up
to 2 seconds (or until the owner PF flushes all trackers), and non-LL_TS E8=
10
hits the same tight re-trigger loop in ice_misc_intr_thread_fn().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-jk-e825-e8=
30-timecounter-v6-0-0ec1a718cb8a@intel.com?part=3D2
