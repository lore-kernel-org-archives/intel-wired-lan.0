Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA28606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 16:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pg+rOqXH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FR64dUPx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 16273404F7;
	Mon, 21 Dec 2026 16:37:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pFSpt77a6hhK; Mon, 21 Dec 2026 16:37:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DD3A840569
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797871024;
	b=sRJpmy1zZco6BTxaBXMPemeBLvBZgbDX9UQeF8fhcWwen7eTlgcf24+ocN7fqn2bgFhV
	 Oz0SiWgdv1vwXt0yfEsvpG3eja0/0ShWz6/9c/h7xdan/hMgN5r4swAo1dt4lFDGqDixt
	 6gz4bqEr9OpM9ibsEYPeitMdMQwMP7tTvIY07m7RF5xof5/XuN5vNeQo6pEEKylxJuK30
	 A2fTeGrawNLM+9LkZ3QRM4JBXp+nykC2sn2/6bV4Fqh4TaGZl/HkuUkr6UvsN67FLElmR
	 VSqwuQOCaztCD4zc+w+23an6Aw1PCjF9CKUgZkMyZnViIQI2GChNj23iGnOKCsgbMwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871024;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WojfLGLppw6EOOxaBPGMWHPSkWnSgYymy/oZXsjBJjs=;
	b=hW5/bKmJNzZzje5o1bFK/sdQ2tPzGJ0bbpt1Ve/nm5Ds2kTWu6Dit/s83Zfh413RNLmN
	 ymUBykYt7MdMeI7reLnvVVcncba0VxVFQzrRMX5XF1lH/mE59yUgh4ZgQL2UkM8i//P+S
	 R3gZUPkkdKlhfb8QYSj5CCBms7iDBirEjQnehzNCNa3y9VkSRNWEMr6rhvKrMpYczGgx1
	 uIUCbEyq5QcE64szpiwWGdXR+0tyUm3pDu+7RmQJS+5luy3HHkPA93XmppbeMzHCvHALL
	 tzqveLkRSlJLhW+6oJfz4xs6sbmkrRkkvUy/6A0kj6UlxjglCwizHhsYz9HkGeVA7Fw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FR64dUPx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797871023;
	bh=WojfLGLppw6EOOxaBPGMWHPSkWnSgYymy/oZXsjBJjs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pg+rOqXH/tuc8gVjtVQLv0Nb1mWyKH3Y+obba26Yb4gOdLaE0kbhlrQtl/eE5iJ3W
	 hn4q9G/nGmNKk0rh4fh0LZJk6HZTQ/nV5+BgQx4frcxupmdA61bQCDMjuIGLBAEYJE
	 lmGC23eUsL741td5puRf1ui0khEgb+nmb8e39W3Z94SyQ0OZ+C93yHVIZLteujGeUv
	 yTUBwAHe8yhp/CgXjN+JD1S50dByQThHMYoTRR8fRGIdr+pBVv2O7QA05ziaxwPINy
	 FNhz17g+sYlPc71di/E5qRKXzlEOoNzpZRpZvWUDhl5pliWtFoXCr9cYOSmHYMp14A
	 XVsMvoh4N0Npg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD3A840569;
	Mon, 21 Dec 2026 16:37:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B3A596C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 16:37:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AA67A404F7
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 16:37:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GZDeOQPdnMq2 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 16:37:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5DCB14056E
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=FR64dUPx
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5DCB14056E
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 16:36:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 67D8B620F9;
 Mon, 21 Dec 2026 16:36:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A046B1F000D9;
 Mon, 21 Dec 2026 16:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797871018;
 bh=WojfLGLppw6EOOxaBPGMWHPSkWnSgYymy/oZXsjBJjs=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=FR64dUPx67sbbV4tvbvZXqitMO4SHRsxqmA1mIaIFKcMLnyyoNEc7YEMkS2/W+H+X
 0ax+THQmSeZr0ScinPMfTRJfC8LI3hkQqtxZ3dOC8AngF6SQgNaHzHR2QFzfqFnNg7
 2W1l4BIbM/cWJu++SJBp59/zPphFM+q2HQZCGWwC3wPdADejzGFy2YuZtopVUfyrll
 euABEer4DIEcTvIBZ0nX1xq7pjdzrBIGUCjDU9wILONBk4AwLoio9YM/Z6JQ13jWTp
 IUivn2vJwb6y0pYdpNZ6BCpBpiHvLcdZf75JTCxOhNU/RrHfkg1/PBymX8hZQJ/fa7
 482EboNuyxZFA==
Subject: Re: [PATCH net v10 3/5] igb: fix RTNL assertions when resuming from
 runtime suspend
From: netdev-bot+sashiko@kernel.org
To: antonio@mandelbit.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 janislacis06@gmail.com, jedrzej.jagielski@intel.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, sriram.yagnaraman@ericsson.com, kurt@linutronix.de,
 maciej.fijalkowski@intel.com, hkallweit1@gmail.com, joe@dama.to,
 rafael@kernel.org, sven.auhagen@voleatech.de, netdev@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
 stable@vger.kernel.org
Date: Mon, 21 Dec 2026 16:36:56 +0000
Message-ID: <179787101620.3147.7680130264904124552@kernel.org>
In-Reply-To: <20261217154909.2455384-4-antonio@mandelbit.com>
References: <20261217154909.2455384-4-antonio@mandelbit.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] igb: deferred NAPI linking breaks AF_XDP busy polling in
  xsk_bind()
- [Low] The comment and design of igb_rtnl_resume_task() rely on an
  invariant that doesn't fully hold.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a
  deadlock that is still present at the end of the series.

--

igb: fix RTNL assertions when resuming from runtime suspend

A runtime resume doesn't hold RTNL, so this patch stops __igb_open() from
setting the real queue counts and linking queues to NAPIs on that path.
Both steps move to a new work item, igb_rtnl_resume_task(), which takes
RTNL. Packets on stack queues the device no longer has are dropped in
igb_xmit_frame(), and ASSERT_RTNL() moves from igb_write_rss_key() to
igb_set_rxfh().

Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 5aefc605a464a..8d6a0dee69e76 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -4173,10 +4176,51 @@ static int igb_sw_init(struct igb_adapter *adapter)
>  	return 0;
>  }
>  
> +static void igb_link_queue_napis(struct igb_adapter *adapter)
> +{
> +	int i;
> +
> +	for (i = 0; i < adapter->num_q_vectors; i++)
> +		igb_set_queue_napi(adapter, i, &adapter->q_vector[i]->napi);
> +}
> +
> +/* Some settings need RTNL, which isn't held when resuming from runtime
> + * suspend: apply them from here instead, if the device is still up. Resume
> + * it before taking RTNL, which a runtime suspend takes too; then no resume
> + * or suspend can run until pm_runtime_put(). A failed resume is caught by
> + * pm_runtime_get_sync(); there are no q_vectors after a system suspend or
> + * shutdown that started after the runtime resume.
> + */
> +static void igb_rtnl_resume_task(struct work_struct *work)
> +{
> +	struct igb_adapter *adapter = container_of(work, struct igb_adapter,
> +						   rtnl_resume_task);
> +	struct device *dev = &adapter->pdev->dev;
> +
> +	if (pm_runtime_get_sync(dev) < 0)
> +		goto out;
> +
> +	rtnl_lock();
> +	if (netif_running(adapter->netdev) && adapter->num_q_vectors) {
> +		if (netif_set_real_num_queues(adapter->netdev,
> +					      adapter->num_tx_queues,
> +					      adapter->num_rx_queues))

[Severity: Low]
Does the "there are no q_vectors after a system suspend" part of the
comment above hold for the whole system resume path?

In __igb_resume() with rpm == false, igb_init_interrupt_scheme() runs
before RTNL is taken, and rpm_lock is only taken for rpm == true:

__igb_resume() {
    ...
	if (rpm)
		mutex_lock(&adapter->rpm_lock);

	if (igb_init_interrupt_scheme(adapter, true)) {
    ...
	if (!rpm)
		rtnl_lock();
    ...
}

igb_init_interrupt_scheme()->igb_set_interrupt_capability() then writes
the fields this work reads, with no lock held. With VFs present and an
MSI fallback, it also sleeps before it resets them:

igb_set_interrupt_capability() {
    ...
	adapter->num_rx_queues = adapter->rss_queues;
    ...
	adapter->num_q_vectors = numvecs;
    ...
		pci_disable_sriov(adapter->pdev);
		msleep(500);
    ...
	adapter->num_rx_queues = 1;
	adapter->num_tx_queues = 1;
	adapter->num_q_vectors = 1;
    ...
}

Suppose an instance of this work gets past pm_runtime_get_sync() before
a system suspend, for example one queued by the runtime resume at the
start of system suspend, and is still waiting in rtnl_lock(). Nothing
appears to cancel or flush it across the suspend. system_percpu_wq is
not freezable, and __igb_shutdown() doesn't cancel the work.

If it gets RTNL inside that window on resume, it would see netif_running()
and a non-zero num_q_vectors. It would then pass counts that are being
rewritten at the same time to netif_set_real_num_queues().

Could that log a spurious "error setting real queue count", or briefly
push an intermediate count (rss_queues before the MSI fallback) to the
stack? The NAPI linking below looks safe, since __IGB_DOWN stays set
until __igb_open() runs. The data race and the comment still look
inaccurate.

> +			netdev_err(adapter->netdev,
> +				   "error setting real queue count\n");
> +		/* PCI error recovery unlinks them, igb_up() links them again */
> +		if (!test_bit(__IGB_DOWN, &adapter->state))
> +			igb_link_queue_napis(adapter);
> +	}
> +	rtnl_unlock();
> +out:
> +	pm_runtime_put(dev);
> +}

[ ... ]

> @@ -4292,7 +4337,7 @@ static int __igb_open(struct net_device *netdev, bool resuming)
>  
>  int igb_open(struct net_device *netdev)
>  {
> -	return __igb_open(netdev, false);
> +	return __igb_open(netdev, false, true);
>  }

[Severity: High]
This isn't a bug introduced by this patch, but the RTNL vs runtime
suspend deadlock is still there at the end of the series.

igb_runtime_suspend()->__igb_shutdown() takes RTNL unconditionally
while the device is RPM_SUSPENDING:

__igb_shutdown() {
    ...
	rtnl_lock();
	netif_device_detach(netdev);
    ...
}

Meanwhile, several RTNL holders call pm_runtime_get_sync() on the same
device:

  igb_open()->__igb_open(resuming=false), e.g. from ip link set up
  __dev_ethtool() in net/ethtool/ioctl.c
  ethnl_ops_begin() in net/ethtool/netlink.c
  igb_xdp(), added by "igb: resume the device before changing XDP or XSK
  settings"

A synchronous rpm_resume() waits with no timeout for RPM_SUSPENDING to
end. The suspend callback is waiting for RTNL, so neither side can make
progress. Can RTNL then stay held forever, hanging all network
configuration on the system?

This can happen with power/control set to auto and no link. Five seconds
after igb_runtime_idle() schedules the suspend, a routine ethtool query
from a network management daemon could hit the window.

The commit "igb: resume the device before changing XDP or XSK settings"
notes that this deadlock predates it and "needs a runtime suspend that
doesn't take RTNL".

v10 dropped "igb: don't wait for RTNL when runtime suspending" and keeps
runtime suspend taking RTNL. The new work item avoids the inversion
itself by taking its PM reference before RTNL, but the existing
inversion is left as is. Is a follow-up planned for it?

[ ... ]

> @@ -4247,7 +4291,8 @@ static int __igb_open(struct net_device *netdev, bool resuming)
>  	for (i = 0; i < adapter->num_q_vectors; i++) {
>  		napi = &adapter->q_vector[i]->napi;
>  		napi_enable(napi);
> -		igb_set_queue_napi(adapter, i, napi);
> +		if (rtnl_held)
> +			igb_set_queue_napi(adapter, i, napi);
>  	}
>  
>  	/* Clear any pending interrupts. */

[Severity: Medium]
Does moving the NAPI linking into igb_rtnl_resume_task() break busy
polling for AF_XDP sockets bound while the device is runtime suspended?

When an igb interface that is up goes into runtime suspend,
__igb_shutdown() runs __igb_close() and igb_down(). igb_down() unlinks
every queue with igb_set_queue_napi(adapter, i, NULL).

Suppose userspace then binds a zero-copy AF_XDP socket. xsk_bind()
takes rtnl_lock() and calls xp_assign_dev(), which reaches igb_xdp()
through ndo_bpf(XDP_SETUP_XSK_POOL). igb_xdp() resumes the device with
pm_runtime_get_sync(), so the resume runs as:

  __igb_resume(dev, true)
    __igb_open(netdev, true, false)
      /* igb_set_queue_napi() skipped, rtnl_held is false */
    schedule_work(&adapter->rtnl_resume_task)

igb_xsk_pool_enable() and igb_txrx_ring_enable() don't link the queues
either. The work item can't get RTNL until xsk_bind() releases it.

Right after xp_assign_dev() returns, xsk_bind() checks the Rx queue:

  rxq = __netif_get_rx_queue(dev, qid);
  if (rxq->napi)
      __sk_mark_napi_id_once(sk, rxq->napi->napi_id);

At that point rxq->napi is still NULL, so sk->sk_napi_id stays 0.
xsk_bind() is the only place that sets sk_napi_id for an XSK socket.
sk_busy_loop() and xsk_no_wakeup() therefore never see a valid NAPI ID
for the lifetime of that socket, even after the work item links the
queues. Packets are still delivered, but the busy polling that
b75a1dea500f was meant to enable silently stays off.

The same thing happens if the bind lands after an asynchronous runtime
resume but before the work item gets RTNL.

The later patches in the series don't seem to change this. igb_xdp()
already holds RTNL when it resumes the device. Could it link the queues
itself after pm_runtime_get_sync()? Or is there a better place for the
RTNL holders that resume the device to do it?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217154909.2455384-1-antonio%40mandelbit.com
