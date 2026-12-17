Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8031A606A323
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 21:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=U50NTBT+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HH8Plt7S
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C1F782168;
	Thu, 17 Dec 2026 21:45:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uzLZDSxjQkyD; Thu, 17 Dec 2026 21:45:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 650D682234
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797543904;
	b=FafNyb09h1K3iUPnI06vHAel+4InRn7Nk/uWHEa/s5BTAT6zVPXNNxpJlYfjpkzGYxBB
	 QjcQZ7LnQUPJ2+NIH0SyP6b/yt7RBzWkhbtWbK7mACVm1AbGg6Wc9AiPdu6wMFa2mb3PK
	 BiZeLIPo4VvxnnP2LD4XXBfQSiDBqizkvgRXRyjU+gyh/6SVzkNGftWCb4X3MYX4xochk
	 j+V1hAcJ941mwYXH8J/3p9nmwhId9TXUHO5wzAIbwMYuN8epX65egGxYXtVjKWDoIYSH4
	 CBR5SHd78lR/Ua49hRssjS0Wo0uapT7s99baPjUQ7WfjzF66Mlkgs9ePjfJEg2WRRdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797543904;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=O/755vbo6sAZAKCWvfKGzaZdesKnzLyENbgwlva/5jE=;
	b=SAijxYMBJBTNEeVVy5+Gh46pvWdkhRSW3lWH4cC6X8l2QK9COyi9NcOpb5DWfMadgoED
	 fIvnBXLoo8F/bcYrbMU+ZbuhiOIRY670TN/dP9Tn7NAfRufRjXkgSzcadQPhu6efXPnnY
	 r93sAWfRteCfDOzHggmDYaWYUIW+tx2z8lXsFsscZ2/8SJSmbKWot6pGZwOn/W9SQfH7S
	 ccT6iA2kJ+hf19ICmGw3j6eUPZV5BekL1yz0CLTY0p5O7m/w4y2qrMz1YRbMAnLCSSjh+
	 AGLLaYFp1R7beOknTWva+kooGsGaqBmg1ojKhKFH59gglH20JcI6Wff8d5R3bsy3wlg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797543904;
	bh=O/755vbo6sAZAKCWvfKGzaZdesKnzLyENbgwlva/5jE=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=U50NTBT+5Yh8HY03nKXCr4G2a5COHFcXD20h70rY8PiDr724vr3qI01K22AmYn1PR
	 FV1r5DYsfEEfsKGODxFSxQt5axBAwSsh108QpTgAD4tlBcXFDqXJjUlIDwg7UWM7Go
	 jb0knyqfkZGEvKTyagicCtwGrO+P0CPQGQLFAGx1M9cPubpYCh0/wyjDujvyUzcJSj
	 L7/ZoXc8b1zSqq/WPwflwIir7NoW/1Z2rlWWn9n//mvrBxlqjrNRTZii6jJyaAquOS
	 YKf/HRruwA54NICHG9mjtHrQ+68ew17kbTH1Z3HNrzn/z7rt0tOkxQDgB08GP/Gsp1
	 J6DsSi2ckaEAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 650D682234;
	Thu, 17 Dec 2026 21:45:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D29E111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:45:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 62BC640DF9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:45:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sp3wph-r93cF for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 21:45:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4FB8E40D7F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=HH8Plt7S
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4FB8E40D7F
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 21:45:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9F99D456C2;
 Thu, 17 Dec 2026 21:45:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2C61F000D9;
 Thu, 17 Dec 2026 21:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797543900;
 bh=O/755vbo6sAZAKCWvfKGzaZdesKnzLyENbgwlva/5jE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HH8Plt7Sqn1e1Pxso33xE5zrqE8vjTy8lnMy57a5G4lWZrPwipkFDPp2xm2Jn2CSu
 J05Pb+3cfWbt8uf0W8mq6XV0aepHnXfbUzBgGZFHKF9fDscWh4JraNqcjPOB72NoHJ
 sMDz0nDUc1CQEuUi6/X3Bh/5WkAZ0Y60KYddf6vpZKzKgOfcFlIbfiQ8e15EqI+DEX
 4kdYFHL5XnRGN9YTr6mwb626+76kW+OmeBxbQCwcwJY/T6eV0rq7D6c67JTkt1RJ/D
 geUasb1VCX0dmMBDWYZ8eYxPorAG/7WukONonSAgcohtyd5HBMjPNbuX8RthOxeFJc
 G/AS4ynP7Ym2Q==
Message-ID: <sashiko-outbox-276283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v7 8/8] ice: convert ice_ptp_periodic_work to
 .do_aux_work
To: "Jacob Keller" <jacob.e.keller@intel.com>,
 "Intel Wired LAN" <intel-wired-lan@lists.osuosl.org>
In-Reply-To: <20261217-jk-e825-e830-timecounter-v7-8-b2071436060a@intel.com>
References: <20261217-jk-e825-e830-timecounter-v7-0-b2071436060a@intel.com>
 <20261217-jk-e825-e830-timecounter-v7-8-b2071436060a@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:44:59 +0000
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ice: PTP aux worker stays active after ice_rebuild() failure
- [Medium] ice: ptp->clock UAF/NULL deref racing reset/rebuild with
  ice_ptp_release()
- [Medium] ice: unconditional cached PHC check at NAPI poll entry in Rx
  clean paths
- [Medium] ice: redundant cached PHC check and duplicate latch read in
  ice_xdp_rx_hw_ts()
- [Low] ice: ice_ptp_init() skips mutex_destroy() on ice_ptp_init_port()
  error
--

commit 4f6452a267207b40c4340a9e6e1f4e175ba98e4e
Author: Jacob Keller <jacob.e.keller@intel.com>

ice: convert ice_ptp_periodic_work to .do_aux_work

This commit converts ice_ptp_periodic_work() to use the PTP clock's
.do_aux_work callback, removing the per-PF kthread worker.  It also
removes ice_ptp_queue_work() and schedules the periodic worker directly
at the end of ice_ptp_rebuild().

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 6def9f277774b..65ee9c449a3cf 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7844,8 +7844,6 @@ static void ice_rebuild(struct ice_pf *pf, enum ice=
_reset_req reset_type)
>  	/* Restore timestamp mode settings after VSI rebuild */
>  	ice_ptp_restore_timestamp_mode(pf);
> =20
> -	/* Start PTP periodic work after VSI is fully rebuilt */
> -	ice_ptp_queue_work(pf);
>  	return;
> =20
>  err_vsi_rebuild:

[Severity: Medium]
Does scheduling the PTP auxiliary worker inside ice_ptp_rebuild() leave it
running if a later step in ice_rebuild() fails?

If ice_vsi_rebuild_by_type() fails after ice_ptp_rebuild() succeeds,
ice_rebuild() jumps to err_vsi_rebuild and calls ice_shutdown_all_ctrlq()
without cancelling the worker or leaving ICE_PTP_READY.  The worker then
keeps firing every 500 ms against shut-down control queues until driver
unload, logging repeated CGU read failures in ice_ptp_tspll_monitor() on
E825C and issuing PHY reads in ice_ptp_maybe_trigger_tx_interrupt().

On a successful rebuild taking longer than 10 ms, ice_ptp_periodic_work()
can also run and write PFINT_OICR before ice_ptp_restore_timestamp_mode()
reconfigures the interrupt masks.  Scheduling the worker after
ice_ptp_restore_timestamp_mode() (or cancelling it in err_vsi_rebuild)
would avoid both.

> diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ether=
net/intel/ice/ice_ptp.c
> index 36b3ea1f4fa13..2277237f09f7a 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ptp.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ptp.c

[ ... ]

> @@ -2850,28 +2846,31 @@ static void ice_ptp_tspll_monitor(struct ice_pf *=
pf)
> -	if (ice_pf_src_tmr_owned(pf)) {
> -		mutex_lock(ice_hw_to_ptp_lock(hw));
> -		ice_ptp_update_cached_phctime(pf);
> -		mutex_unlock(ice_hw_to_ptp_lock(hw));
> -	}
> +	mutex_lock(ice_hw_to_ptp_lock(hw));
> +	ice_ptp_update_cached_phctime(pf);
> +	mutex_unlock(ice_hw_to_ptp_lock(hw));

[Severity: Medium]
On the cached PHC time lookup added earlier in commit "ice: store cached
PHC time in ice_adapter", is it necessary for ice_clean_rx_irq() and
ice_clean_rx_irq_zc() to call ice_is_ptp_cached_time_valid() at NAPI poll
entry?

drivers/net/ethernet/intel/ice/ice_txrx.c:ice_clean_rx_irq() {
	...
	hwts =3D rx_ring->ptp_rx &&
		ice_is_ptp_cached_time_valid(rx_ring->pkt_ctx.phc);
	...
}

ice_napi_poll() runs the Rx clean path on every poll, including Tx-only
completion interrupts on shared q_vectors, empty polls, and AF_XDP
zero-copy polls.  When Rx timestamping is enabled, each poll pays for a
read_seqcount_latch() loop on adapter->phc and ktime_get_coarse_boottime()
even though hwts is only used inside construct_skb (which in
ice_clean_rx_irq_zc() is only hit on ICE_XDP_PASS).  Evaluating hwts
lazily on first entry into construct_skb would avoid this overhead.

[Severity: Medium]
Related to commit "ice: store cached PHC time in ice_adapter", does
ice_xdp_rx_hw_ts() do a redundant cached PHC check and duplicate latch
read on every XDP metadata timestamp request?

drivers/net/ethernet/intel/ice/ice_txrx_lib.c:ice_xdp_rx_hw_ts() {
	...
	if (!ice_is_ptp_cached_time_valid(rx_ring->pkt_ctx.phc))
		return -ENODATA;

	*ts_ns =3D ice_ptp_get_rx_hwts(xdp_ext->desc,
				     &rx_ring->pkt_ctx);
	...
}

Calling ice_is_ptp_cached_time_valid() before testing ICE_PTP_TS_VALID
wastes a read_seqcount_latch() loop and ktime_get_coarse_boottime() call
on unstamped descriptors.  For stamped descriptors, ice_ptp_get_rx_hwts()
-> ice_ptp_extend_32b_ts() immediately runs a second read_seqcount_latch()
loop on adapter->phc.  Checking ICE_PTP_TS_VALID first and validating
staleness inside the single latch read in ice_ptp_extend_32b_ts() (as it
already does when rx is false) would avoid both.

[ ... ]

> @@ -3443,7 +3428,8 @@ void ice_ptp_prepare_for_reset(struct ice_pf *pf, e=
num ice_reset_req reset_type)
>  	/* Disable timestamping for both Tx and Rx */
>  	ice_ptp_disable_timestamp_mode(pf);
> =20
> -	kthread_cancel_delayed_work_sync(&ptp->work);
> +	if (ice_pf_src_tmr_owned(pf))
> +		ptp_cancel_worker_sync(ptp->clock);
> =20
>  	if (reset_type =3D=3D ICE_RESET_PFR)
>  		return;

[Severity: Medium]
Can ptp_cancel_worker_sync(ptp->clock) here (and ptp_schedule_worker() in
ice_ptp_rebuild()) race with ice_ptp_release() freeing pf->ptp.clock?

ice_devlink_reinit_down() and ice_remove() call ice_unload() ->
ice_ptp_release() before ice_deinit_dev() stops ice_service_task, while
ice_reset_subtask() runs without devl_lock:

CPU0 (devlink reload)             CPU1 (ice_service_task)
ice_devlink_reinit_down()         ice_reset_subtask()
  ice_unload()                      ice_prepare_for_reset()
    ...                               ice_ptp_prepare_for_reset()
                                        ptp->state =3D ICE_PTP_RESETTING
    ice_ptp_release()                   ice_ptp_disable_timestamp_mode()
      ptp_clock_unregister(clock)
      pf->ptp.clock =3D NULL
                                        ptp_cancel_worker_sync(ptp->clock)
                                          <-- NULL deref / use-after-free

Both ptp_cancel_worker_sync() and ptp_schedule_worker() dereference ptp
unconditionally.  Stopping ice_service_task before ice_unload() (or
serializing ptp->clock teardown against reset/rebuild) would prevent this
NULL pointer dereference or use-after-free.

[ ... ]

> @@ -3875,13 +3835,9 @@ void ice_ptp_init(struct ice_pf *pf)
>  		}
>  	}
> =20
> -	err =3D ice_ptp_init_work(pf, ptp);
> -	if (err)
> -		goto err_exit;
> -
>  	err =3D ice_ptp_init_port(pf, &ptp->port);
>  	if (err)
> -		goto err_release_kworker;
> +		goto err_exit;
> =20
>  	err =3D ice_ptp_setup_pf(pf);
>  	if (err)

[ ... ]

> @@ -3911,10 +3868,6 @@ void ice_ptp_init(struct ice_pf *pf)
>  	ice_ptp_cleanup_pf(pf);
>  err_release_tx_tracker:
>  	ice_ptp_release_tx_tracker(pf, &ptp->port.tx);
> -err_release_kworker:
> -	kthread_cancel_delayed_work_sync(&ptp->work);
> -	kthread_destroy_worker(ptp->kworker);
> -	ptp->kworker =3D NULL;
>  	mutex_destroy(&ptp->port.ps_lock);
>  err_exit:
>  	ice_ptp_clear_update_time(pf);

[Severity: Low]
Does jumping to err_exit when ice_ptp_init_port() fails skip
mutex_destroy(&ptp->port.ps_lock)?

ice_ptp_init_port() unconditionally calls mutex_init(&ptp_port->ps_lock)
before allocating the Tx tracker, and err_exit sets ICE_PTP_UNINIT so
ice_ptp_release() will not destroy it later.  Either adding a label above
mutex_destroy() or destroying ps_lock on error inside ice_ptp_init_port()
keeps the mutex lifecycle balanced under CONFIG_DEBUG_MUTEXES.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-jk-e825-e8=
30-timecounter-v7-0-b2071436060a@intel.com?part=3D8
