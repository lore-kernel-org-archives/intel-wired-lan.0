Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A09606A31D
	for <intel-wired-lan@archiver.kernel.org>; Sun, 13 Dec 2026 02:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=OURHoqE1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHMYk41G
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A3CA4068F;
	Sun, 13 Dec 2026 02:28:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AKES4ujiWpBy; Sun, 13 Dec 2026 02:28:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B67DB4064F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797128912;
	b=LweCblme62q4D5NjWknwzAp2hJgvnMEJq/OhyU0Pr12xcN0gnQ8drkHz/Y7Xrv+xPvKa
	 nAzqXRbxIptBCaHjzUFM56DcA8S5BwOuJtMilqAxvavpY/kP1Toc6N+HDvzh7T9Yn6pWz
	 aolsmAgh3ef5hA7Plm3j7xYz+tT3QrhylywFjarcJ1RrL2V7uRX+Yh8dAEodIF1NmO0Yc
	 nTuZqjqOeE8LFMZg51lSQgYwO+o8wDU3zwkmVcWNlktIidUCNp4moQcKslyyQ1OPkqDil
	 2BFpob8V/RaGQz6wvzqrBkiYaRms64jPy69tDMVxQJyGS4C8WsLaIkNm1cBNpkSgTMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797128912;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=FUb48G0uYoRRgUa4f6tFgMT+OmwaOrtwP43BuSVy0OE=;
	b=W0HlCeA3vdGqrt/r/xrLoI/2IiHV/adjdeMjFDTlCw1ZrOulhnsINGTsRBWwnn0ws4c3
	 j7c1cMPX3KILcXWstJhBKr6B30hBhO1iT4YVKlEaWC/8XIPZlL6eYr3Ro4MwVyGMtmkPA
	 1nTkDx9/VfmTiupYld+DFUvYhLNThy5YWv20uAph6Gmv8xWdWleqbgO3N1PzRbL+MG4gA
	 LL+8aofotCm0BxSCOO+6qkSo4dPGKQvgd7FMUYIoimUX8DsVO7vez4WJSLnnEUsFXcdJZ
	 EV0n/5F+FSbyjNlgHZBV/yEgTBGu+Ht3nI5aZDp1/uLSswawvqyIYMtdnhNb19tQn/w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797128912;
	bh=FUb48G0uYoRRgUa4f6tFgMT+OmwaOrtwP43BuSVy0OE=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=OURHoqE10LBkIr8uGxNtOlKeNHSzODW5j0FVDPYdCXmMvjpYSftckVt5eoyqF4KqG
	 AiD+Vy04gwjrTBg4PBkhUtjCq7EJ91NydazQbJtJ5MjZekRwokz0wVYyEh+njZ3tBr
	 5BD/dvNITwxow7nu+RXVMDYFW2S4lqLzXKOAUKXMFoTrYtu7Jmd1KLBqOUdDg2OnM1
	 3N4SKAzOawrn2O5rbUZv36XekoBTLSjt2QXrP6AWpcu0wfbwop0xjXXod0X0jGuZ4t
	 6qCA0WnhrkzFoPizyGjUfdk7eLkXpDtVSSw6XrNZqixOoVp/lxH+3YCz+94LYFOvnw
	 UV5uEZz4frmZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B67DB4064F;
	Sun, 13 Dec 2026 02:28:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 71CFFD7
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 02:28:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 567B960613
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 02:28:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id orLHMVHIRsOj for <intel-wired-lan@lists.osuosl.org>;
 Sun, 13 Dec 2026 02:28:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 55EF5605E0
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=XHMYk41G
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 55EF5605E0
 for <intel-wired-lan@lists.osuosl.org>; Sun, 13 Dec 2026 02:28:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E72C642213;
 Sun, 13 Dec 2026 02:28:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE6DB1F00936;
 Sun, 13 Dec 2026 02:28:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797128908;
 bh=FUb48G0uYoRRgUa4f6tFgMT+OmwaOrtwP43BuSVy0OE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XHMYk41GAhAp8S0k6ShHrHnJd7hX2RbJGJEBPg7QJjG0IEcTI2q/0XYw16kVBOJs9
 jUiFKXbfZ+u3J716BeXpi6CsmGdHkGVSovdZ6lI9nLRfO7DQgXw9KxBaIdBWP7+QED
 ewpdHJV4aeaqIiJ0ha40NTlgu9poyWziUygz/NMk2vr4B6w7iI+daT2c6+FY3FmnZD
 LYb2i1ohZSYWVz7p/G0svLtp4sCdrZkk6Fwh3QPCp+eqz4hJhlDxnxhGW6zX+5kEqL
 zqI43UvPM9Q4KcSR0De2jrfLCTCKWTbPO2T6ShN9SRLyBnwAOaCuxIO6MT0ggExOEa
 /2eVwejo0fjpA==
Message-ID: <sashiko-outbox-266218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2 1/3] idpf: reset the device before removing
 the RDMA aux devices
To: "Jacob Moroni" <jmoroni@google.com>, intel-wired-lan@lists.osuosl.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261212022755.747945-2-jmoroni@google.com>
References: <20261212022755.747945-1-jmoroni@google.com>
 <20261212022755.747945-2-jmoroni@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 02:28:28 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] idpf: device_lock in idpf_idc_issue_reset_event() causes 30s
  stall on unbind
- [Medium] idpf: deferring idpf_vc_core_deinit() leaves PTP active on
  reset and timeout
- [Low] idpf: WARN_REMOVE in idpf_remove() can be missed by concurrent
  irdma bind
--

commit b827583d4224d000d737687504a4dff00748aad9
Author: Jacob Moroni <jmoroni@google.com>

idpf: reset the device before removing the RDMA aux devices

This commit triggers the hardware reset and waits for completion before
calling idpf_vc_core_deinit() and removing the RDMA auxiliary devices.  It
also adds IIDC_RDMA_EVENT_AFTER_RESET for post-reset notification and
IIDC_RDMA_EVENT_WARN_REMOVE for remove and shutdown paths.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/eth=
ernet/intel/idpf/idpf_lib.c
> index f0ebc0f186204..795e1f15cfa57 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -1939,15 +1939,16 @@ static void idpf_init_hard_reset(struct idpf_adap=
ter *adapter)
>  	/* Prepare for reset */
>  	if (test_bit(IDPF_HR_DRV_LOAD, adapter->flags)) {
>  		reg_ops->trigger_reset(adapter, IDPF_HR_DRV_LOAD);
> -	} else if (test_and_clear_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
> -		bool is_reset =3D idpf_is_reset_detected(adapter);
> -
> -		idpf_idc_issue_reset_event(adapter->cdev_info);
> +	} else if (test_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
> +		/* Notify the RDMA driver that a reset is pending. It will be
> +		 * notified again after the reset completes before the aux devs
> +		 * are removed.
> +		 */
> +		idpf_idc_issue_reset_event(adapter->cdev_info,
> +					   IIDC_RDMA_EVENT_WARN_RESET);
> =20
> -		idpf_vc_core_deinit(adapter);
> -		if (!is_reset)
> +		if (!idpf_is_reset_detected(adapter))
>  			reg_ops->trigger_reset(adapter, IDPF_HR_FUNC_RESET);
> -		idpf_deinit_dflt_mbx(adapter);
>  	} else {

[Severity: Medium]
Does deferring idpf_vc_core_deinit() leave the PTP clock registered and
idpf_ptp_do_aux_work() running throughout the reset and indefinitely if
idpf_check_reset_complete() times out?

Previously, idpf_vc_core_deinit() called idpf_ptp_release() before
trigger_reset(), cancelling the 500ms aux worker and unregistering the PHC.
On a PF with IDPF_PTP_DIRECT access, idpf_ptp_read_src_clk_reg_direct() and
idpf_ptp_get_sync_device_time_direct() do not check idpf_is_reset_in_prog()
or 0xFFFFFFFF responses, so they keep writing cmd_sync, reading clock
registers, and returning 0 with bogus or all-ones timestamps to userspace
and cached_phc_time.

Gating direct PTP MMIO accesses on idpf_is_reset_in_prog(adapter) or
calling idpf_ptp_release() before triggering the reset would avoid this.

[ ... ]

> @@ -1962,6 +1963,13 @@ static void idpf_init_hard_reset(struct idpf_adapt=
er *adapter)
>  		goto unlock_mutex;
>  	}
> =20
> +	if (test_and_clear_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
> +		idpf_idc_issue_reset_event(adapter->cdev_info,
> +					   IIDC_RDMA_EVENT_AFTER_RESET);
> +		idpf_vc_core_deinit(adapter);
> +		idpf_deinit_dflt_mbx(adapter);
> +	}

[Severity: Medium]
Can delivering IIDC_RDMA_EVENT_AFTER_RESET under
device_lock(&cdev_info->adev->dev) in idpf_idc_issue_reset_event() cause a
30-second stall when irdma is unbound or unloaded during a reset?

CPU0                              CPU1
idpf_init_hard_reset()
  mutex_lock(&vport_ctrl_lock)
  idpf_idc_issue_reset_event(WARN_RESET)
  reg_ops->trigger_reset()
  idpf_check_reset_complete()
                                  device_release_driver_internal()
                                    device_lock(&cdev_info->adev->dev)
                                    ig3rdma_core_remove()
                                      idpf_idc_vport_dev_ctrl(..., false)
                                        ...
                                          irdma_wait_hw_reset()
                                            wait_for_completion_timeout()
  idpf_idc_issue_reset_event(AFTER_RESET)
    device_lock(&cdev_info->adev->dev)  <-- blocks 30s on CPU1

With commit "RDMA/irdma: Wait for reset completion before releasing memory",
rf->hw_reset_started is already set when ig3rdma_core_remove() runs, so it
skips complete_all(&rf->reset_comp) and waits in irdma_wait_hw_reset() while
destroying IB resources (such as ib_mad's GSI QP1/CQ).  That blocks
idpf_init_hard_reset() from delivering AFTER_RESET while vport_ctrl_lock is
held, and when the 30-second timeout expires rf->hw_reset_done is still
false, causing irdma_dereg_mr() to fail with -EBUSY and leak pinned pages.

Two DMA-after-free paths also remain on concurrent unbind: if no vport IB
device is bound, ig3rdma_core_remove() enters irdma_ctrl_deinit_hw() without
calling irdma_wait_hw_reset() and frees AEQ, CEQ, CCQ, HMC, and CQP DMA
memory while the reset is still in progress; if unbind acquires device_lock
between idpf_idc_request_reset() and WARN_RESET, !rf->hw_reset_started is
still true so it completes reset_comp early and frees DMA memory before
trigger_reset() runs.

Signaling reset completion via state or a completion on cdev_info without
taking device_lock(&cdev_info->adev->dev) would let ig3rdma_core_remove()
wait cleanly for the hardware reset.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/et=
hernet/intel/idpf/idpf_main.c
> index 21be83dc82b1b..30c9ccd4cb839 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_main.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
> @@ -134,6 +134,11 @@ static void idpf_remove(struct pci_dev *pdev)
>  	if (adapter->num_vfs)
>  		idpf_sriov_configure(pdev, 0);
> =20
> +	/* The reset task cannot run any more. Tell the RDMA driver not to wait
> +	 * for a reset while its devices are removed.
> +	 */
> +	idpf_idc_issue_reset_event(adapter->cdev_info,
> +				   IIDC_RDMA_EVENT_WARN_REMOVE);
>  	idpf_vc_core_deinit(adapter);

[Severity: Low]
Can a concurrent irdma bind miss this one-shot IIDC_RDMA_EVENT_WARN_REMOVE
event and stall idpf_remove() for 30 seconds?

CPU0 (idpf_remove)                CPU1 (modprobe / sysfs bind)
idpf_idc_issue_reset_event(WARN_REMOVE)
  /* !adev->dev.driver, dropped */
idpf_vc_core_deinit()
  idpf_ptp_release()
                                  ig3rdma_core_probe()
                                    /* rf->reset_comp uncompleted */
                                  ig3rdma_vport_probe()
  idpf_deinit_task()
    idpf_vport_dealloc()
      idpf_idc_deinit_vport_aux_device()
        ig3rdma_vport_remove()
          /* CQP destroy fails -> waits 30s for reset_comp */
  idpf_idc_deinit_core_aux_device()  <-- not reached until timeout

Because idpf_idc_issue_reset_event() drops the event when no driver is bound
and idpf_deinit_task() tears down vport auxiliary devices before
idpf_idc_deinit_core_aux_device() runs ig3rdma_core_remove(), any CQP
destroy failure during vport removal waits for an AFTER_RESET that
vc_event_task will never send once IDPF_REMOVE_IN_PROG is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212022755.7479=
45-1-jmoroni@google.com?part=3D1
