Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048E0606A69C
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 16:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=O+Uho7vP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UA+g7EUd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DBEBC60658;
	Fri, 18 Dec 2026 16:45:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ty9v5YMO7Cdf; Fri, 18 Dec 2026 16:45:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D1CCF60670
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797612344;
	b=clmTYQnbc9wd3iCssPdqPqaNriob9yup/rwm4Uq2A1ZuV/mrxeSHEV1JgQcczkGxZC8R
	 I/O8lfdPC8lwHlptvBWBMv4i2yTx7QUFBlmsFMqCBNEVDqABwyY2AVAsAR8QaF6ddgfvR
	 IPHTWbGD9Dg7Iaw69OHsVLLPowQsSvlY3J/O4imrgbYdc/+kIg+pvGq063ES2ynT/pCaX
	 4Bjejzly1MfLU5zeS63+h1MOzqVGpjLULt/jJZQ81dvEpVmYxMURIlyqdigd2RFI75kWU
	 gDz89hjoMOu+Rpk54ySANtu11+hcb8IqfEt8n7U/kuajBS3VB2Dmx4+sk99YkuKVDnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797612344;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=96Y0PBySqxc0nuVkGLgnqTYxceWA/yQpZy5N9h5Vfrw=;
	b=BOydsO1N7kox057UtXXKc7wy3I0Yyh8Ou++jj6EAjoMeTK2Ig7WLZIiKgyyhASIhGMec
	 9Adcw62UxNRT41wTq/OEKIWgsY+qaLl65Y6HM0x6rvGygTmOdZXZqmXdfEikLq6QAJFpu
	 jx0cH8KOXw1ArijkX2LlTGJQu8rgublcuJpM5A29VrsS86Cjgdtms1jlftnA8u5T1Ao2e
	 g716jiCaDZbx9R67B0g8cjpXiQ9cXSJ7l9al+CNhwBRvmURzGpXrN7wq9LkMDc1tCGw+2
	 9uFX9i5KtILeBzMFCaKXi4YBTpiOOSeKAmHtFhl6jhxtkwlFHhYGoRWlV9sbkV7LfjA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797612344;
	bh=96Y0PBySqxc0nuVkGLgnqTYxceWA/yQpZy5N9h5Vfrw=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=O+Uho7vPDl+K940B3/6Zsy29M9iA1NHpwnI/Y9URxOsRiGgwO9EHZZxHiI+mPyz+9
	 vLoh1gTKfB4jDlWFBczJ4N73b0Wu9mycUOqIcsbN/Ksh/myha8R3VGpD5cR0fnJkpA
	 ZSvvjH0ByMxJzsW3UfDMST45rgR0nw3ipi8QKL36zWx68D6neFp4c5uEhZgDMq4EYf
	 xOY5mcMz/uiHZYBPrwiwj4ZzssljLGLjIIfsAYHDaWxhpZ6ZfHvioMBaQJ/qLrpgn2
	 nd9kRUEBjFraImDX606tqTvBPpMfMvEk0hzSEBRx+u8ceoHkTcjvUzUXRIXdhCoMYw
	 SPTXiFFc4kL9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D1CCF60670;
	Fri, 18 Dec 2026 16:45:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 73342D7
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 16:45:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5931A40CA9
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 16:45:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sarJ5IHtSfws for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 16:45:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 29E6840672
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=UA+g7EUd
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 29E6840672
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 16:45:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B89CB61D4C;
 Fri, 18 Dec 2026 16:45:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 603FF1F000DD;
 Fri, 18 Dec 2026 16:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612338;
 bh=96Y0PBySqxc0nuVkGLgnqTYxceWA/yQpZy5N9h5Vfrw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=UA+g7EUdqLcBEAWqeomxl1aa5DPnOmjmjIZ7RfPAxu73iO2MxN6Xy+83/rLzEIrzR
 VFRw2Laz2HaNA5Ms6TSzjOnucrq68kPH0VzG1Bd+f2yS1H1UIoWHcsx1xxaCZUk0z+
 3p11BC4nRKo8Vd+tw68fhqnTLoluu6ijRVjyHTLvq1hPaHrC5QnSYhRgxC4PMbnSCL
 qVWQvVczpg0c25Se11I8IHcdleCRiCxVyxKleJgcQ3+LrGS+F6PW8Ha6F+D+NiKCjY
 wGRCrKBDyA/voYFGYyTGVo+KHebS697Heuti/vIb3xgVqIKJTjBDfIBWWYlWRrefk+
 0ytQrdk0wDABw==
Message-ID: <sashiko-outbox-278200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net] idpf: quiesce completion queue cleaners before
 the SW marker poll
To: "Emil Tantilov" <emil.s.tantilov@intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261218160855.38591-1-emil.s.tantilov@intel.com>
References: <20261218160855.38591-1-emil.s.tantilov@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:45:38 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] idpf: early IDPF_VPORT_UP clear races idpf_set_rx_mode() on
  soft reset
- [Medium] idpf: napi_disable() before dyn_ctl zero races NAPI poll tail
  re-arm
- [Medium] idpf: idpf_xdpsqs_quiesce() skipped if XDP detached during
  remove
--

commit afa52c9cdec95210a18ebae309bc799ecd00dc39
Author: Emil Tantilov <emil.s.tantilov@intel.com>

idpf: quiesce completion queue cleaners before the SW marker poll

This commit introduces idpf_vport_intr_dis() and idpf_xdpsqs_quiesce() to
disable NAPI, mask vector interrupts, disable DIM, and stop XDPSQ cleanup
timers before sending DISABLE_QUEUES in idpf_vport_stop(), the
idpf_vport_open() unwind, and idpf_qp_disable().  It also clears
IDPF_VPORT_UP at the start of idpf_vport_stop() and checks it in
idpf_xdp_xmit().

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/eth=
ernet/intel/idpf/idpf_lib.c
> index f0ebc0f186204..0332ffd41d5ac 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -1017,8 +1017,13 @@ static void idpf_vport_stop(struct idpf_vport *vpo=
rt, bool rtnl)
>  	if (!test_bit(IDPF_VPORT_UP, np->state))
>  		goto unlock;
> =20
> +	/* Link events and ndo_xdp_xmit() now see the vport as down */
> +	clear_bit(IDPF_VPORT_UP, np->state);
>  	netif_carrier_off(vport->netdev);
>  	netif_tx_disable(vport->netdev);
> +	/* The SW marker poll in DISABLE_QUEUES must not race other cleaners */
> +	idpf_vport_intr_dis(rsrc);
> +	idpf_xdpsqs_quiesce(vport);
> =20
>  	chunks =3D &adapter->vport_config[vport->idx]->qid_reg_info;

[Severity: Medium]
Can clearing IDPF_VPORT_UP here leak hardware MAC filters during a soft
reset?

During idpf_initiate_soft_reset(), IFF_UP remains set, so __dev_mc_del()
can invoke idpf_set_rx_mode() under netif_addr_lock_bh() without
rtnl_lock or vport_ctrl_lock while idpf_vport_stop() is running:

CPU0 (soft reset)                 CPU1 (multicast del)
idpf_initiate_soft_reset()
  idpf_vport_stop()
    clear_bit(IDPF_VPORT_UP, ...)
                                  __dev_mc_del()
                                    ... -> idpf_del_mac_filter()
                                      IDPF_VPORT_UP clear, skip HW del
                                      __idpf_del_mac_filter()
    idpf_remove_features()
      idpf_remove_mac_filters()   <-- entry gone, filter leaked in HW

Because idpf_del_mac_filter() skips the virtchnl delete when
IDPF_VPORT_UP is clear but still removes the entry from mac_filter_list,
idpf_remove_mac_filters() never deletes it from hardware and the soft
reset reopens the same vport with the filter leaked.  A concurrent
idpf_add_mac_filter() in the same window inserts an entry without
programming hardware, so idpf_remove_mac_filters() then sends a spurious
VIRTCHNL2_OP_DEL_MAC_ADDR for it.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/et=
hernet/intel/idpf/idpf_txrx.c
> index e3a68b4e97d59..7b4c5d00d46c1 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c

[ ... ]

> @@ -4271,17 +4280,31 @@ static void idpf_vport_intr_dis_dim_all(struct id=
pf_q_vec_rsrc *rsrc)
>  	}
>  }
> =20
> +/**
> + * idpf_vport_intr_dis - Disable NAPI, the interrupts and DIM of the vpo=
rt
> + * @rsrc: pointer to queue and vector resources
> + */
> +void idpf_vport_intr_dis(struct idpf_q_vec_rsrc *rsrc)
> +{
> +	idpf_vport_intr_napi_dis_all(rsrc);
> +
> +	for (u16 v_idx =3D 0; v_idx < rsrc->num_q_vectors; v_idx++)
> +		writel(0, rsrc->q_vectors[v_idx].intr_reg.dyn_ctl);
> +
> +	idpf_vport_intr_dis_dim_all(rsrc);
> +}

[Severity: Medium]
Can a NAPI poll tail still overwrite writel(0, ...dyn_ctl) and re-arm
the vector interrupt after idpf_vport_intr_napi_dis_all() returns?

napi_complete_done() clears NAPIF_STATE_SCHED before returning to
idpf_vport_splitq_napi_poll() (and idpf_vport_singleq_napi_poll()),
which then calls idpf_vport_intr_update_itr_ena_irq() or
idpf_vport_intr_set_wb_on_itr():

CPU0 (vport stop / qp disable)    CPU1 (NAPI poll)
                                  idpf_vport_splitq_napi_poll()
                                    napi_complete_done()
                                      clears NAPIF_STATE_SCHED
napi_disable() returns
writel(0, ...dyn_ctl)
                                    idpf_vport_intr_update_itr_ena_irq()
                                      idpf_net_dim()
                                      writel(intval, ...dyn_ctl)
                                        <-- re-arms vector interrupt

Because idpf_net_dim() runs across all queues before the register write,
the poll tail can re-enable the vector interrupt (and set
dyn_ctl_swint_trig_m) during DISABLE_QUEUES.  idpf_qp_disable() has the
same napi_disable() before writel(0, dyn_ctl) ordering, and never calls
idpf_vport_intr_deinit() afterward.  Waiting for in-flight poll tails
with synchronize_net() before zeroing dyn_ctl would prevent this race.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet=
/intel/idpf/xdp.c
> index cbccd45467681..fc206909cd92f 100644
> --- a/drivers/net/ethernet/intel/idpf/xdp.c
> +++ b/drivers/net/ethernet/intel/idpf/xdp.c
> @@ -228,6 +228,32 @@ void idpf_xdpsqs_put(const struct idpf_vport *vport)
>  	}
>  }
> =20
> +/**
> + * idpf_xdpsqs_quiesce - stop the cleaners of the XDPSQs before disablin=
g them
> + * @vport: vport whose XDPSQs are about to be disabled
> + *
> + * Must be called with IDPF_VPORT_UP clear and NAPI disabled, so that ne=
ither
> + * ndo_xdp_xmit() nor XDP_TX can queue the cleanup timers again.
> + */
> +void idpf_xdpsqs_quiesce(const struct idpf_vport *vport)
> +{
> +	u32 sqs;
> +
> +	if (!idpf_xdp_enabled(vport))
> +		return;
> +
> +	/* Wait for ndo_xdp_xmit() calls that saw the vport up */
> +	synchronize_net();
> +
> +	sqs =3D vport->dflt_qv_rsrc.xdp_txq_offset;
> +	for (u32 i =3D sqs; i < vport->num_txq; i++) {
> +		struct idpf_tx_queue *xdpsq =3D vport->txqs[i];
> +
> +		if (idpf_queue_has(XDP, xdpsq))
> +			libeth_xdpsq_deinit_timer(xdpsq->timer);
> +	}
> +}

[Severity: Medium]
Can idpf_xdpsqs_quiesce() be skipped if an XDP program is detached while
device removal or shutdown is in progress?

idpf_remove() and idpf_shutdown() set IDPF_REMOVE_IN_PROG before
acquiring rtnl_lock or vport_ctrl_lock:

CPU0 (remove / shutdown)          CPU1 (XDP detach)
idpf_remove()
  set_bit(IDPF_REMOVE_IN_PROG, ...)
                                  idpf_xdp_setup_prog(..., NULL)
                                    sees IDPF_REMOVE_IN_PROG
                                    vport->xdp_prog =3D NULL
                                    returns without teardown
  ... -> idpf_vport_stop()
    idpf_xdpsqs_quiesce()
      !idpf_xdp_enabled(vport)    <-- returns early, timers stay live

With vport->xdp_prog cleared while vport->num_xdp_txq is still non-zero,
idpf_xdpsqs_quiesce() skips synchronize_net() and timer cancellation, so
in-flight ndo_xdp_xmit() and XDPSQ timers can still race the SW marker
poll in idpf_send_disable_queues_msg().  idpf_xdpsqs_put() then returns
early on the same check, leaking each xdpsq->timer and skipping
libeth_xdpsq_put().  Checking vport->num_xdp_txq instead of
idpf_xdp_enabled(vport) in both helpers would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218160855.3859=
1-1-emil.s.tantilov@intel.com?part=3D1
