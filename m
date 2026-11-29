Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B6660A2607
	for <intel-wired-lan@archiver.kernel.org>; Sun, 29 Nov 2026 00:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1g5++01g;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhA+iUmI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DEA7560616;
	Sun, 29 Nov 2026 00:37:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JBH5FP8T-iod; Sun, 29 Nov 2026 00:37:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E14DD6061D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795912635;
	b=bCjNQScbgocvV04YNijWYTJ2gjtLLFGggcobsb05gtNAv837toW/HN2EFuU44G9nu0Cv
	 iriSXShevYT3WLAsdktDRyCEIkUc1faOvK5ZocbWprlRDUHMb6fCz1ErDRCdJnxDkE0UM
	 7yoQ0R/fP6d6gB22oF2TD2WA4spNhDrVEEQckmt7/eKs8J7xuniiq3oRZlIRIXSX0FlT/
	 8HH9ZP/GIlVqLJgdso9RbS3Fn88cHEG3KYnVXr8xUPATKNMZIJcUCJ9rQPJHxmzchKGPa
	 95Y3b5ZMh5SIWIRhy/NWXxwAvUaQmRz/ILFHXoGlaI5/YO1HyRz3I2zpJAis7G6vZbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795912635;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qyoooVyAnBdbbdRk5fMNG62R8PvyoGw/4auZjNg0YGw=;
	b=I+LXJYgrS9QvpzkVy7U8WZAyydsQrNemns4hMKIWNTY5YFjnTmlbFwHhbmi1h/jqlw+g
	 r9RbRc/yuQOHzAPPm5+/oaRcsT0R+4pJoiHrw/akO/GhbYypkRi0RJUVBIg/S06tWxhR6
	 CQ3hFDxNWGodxspCQm0erLDUUYAt6YxmPHQqkk5XuLyuCZ4LrghO2onMnykmFcK6QNMXj
	 E8K0WXB9YJMcPt4i3B+vCCbDvnPRdY6R/xfQxN7VjAmT9xj8bK0AFl50ouBSQ76qFsici
	 WfwqNY8VBVpS5ABqlCd4p0IcxWQ6WYyYha0eE9Kb+jOMkM4z/Epo3nxnVclpG/GJJWQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhA+iUmI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1795912634;
	bh=qyoooVyAnBdbbdRk5fMNG62R8PvyoGw/4auZjNg0YGw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1g5++01gVvR4rLe+GNZ6Fy0qhKCE0qOuRjq3KKQiQTdLXpPNmM6Q4n1QoiRZg4XO1
	 qr3chVzq3EhHO3DngM7W++IEwB7btmCalnGcD9FcQuPgYyI+4SiRTTAAws2LwQ9Oz6
	 YmuYjnfbLQJdTof8ecjGK8BwpARd2dZTjL9ipT1eXhGnp9sriEg5Kw4xuOVB+QXCxB
	 CRt4ld0uBAYk/qRnqmVjgViF8CDHFcBGAg2gTdVOn9nL1X5XMC2kSVuBV3tkZOzdNh
	 FlQ2F0iUV7Kbhg0MpE/hb9PUG8NjvpIr5wEUESiCOZQO5Kbl/qplkDNkHdNUYiNmkd
	 aUspL3DZzckyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E14DD6061D;
	Sun, 29 Nov 2026 00:37:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5455D49D
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 00:37:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4688C60640
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 00:37:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ilWN8VmkqQOu for <intel-wired-lan@lists.osuosl.org>;
 Sun, 29 Nov 2026 00:37:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 05FA86061B
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=RhA+iUmI
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 05FA86061B
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 00:37:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 27C05417D3;
 Sun, 29 Nov 2026 00:37:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0139E1F00896;
 Sun, 29 Nov 2026 00:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795912630;
 bh=qyoooVyAnBdbbdRk5fMNG62R8PvyoGw/4auZjNg0YGw=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=RhA+iUmIul1xFJomtpKy+F6eH5GAAlajgcVQN4bQkmG09XaRObpdf1sNDF66kRuXi
 6O2eFZPsS+OYkwehTUZY/Oa6E8X0YI9XGNvVMELdWVzaM3NB3/XA/xWase+0WAKab7
 /zPMMxN92zbz18Bc8jbTAkeCVmocvm9UC7AsNqzE93qONbj7M0uBODFo39pryLjuka
 qrijV/MTQQgA1SnwYKIYC17O29lXSXGxYbNaUsUzSXDHrT7Zs1y4FucYU3Zpt+WOlw
 lkaEuvpPuIarpm1XBGqvLFwjFXQbpncwvf8lM+3N4IZe8cq/s9h/MHyKBhFB/ZhhJy
 eltl/R+vNxBLA==
Subject: Re: [PATCH net v5 5/6] igb: resume the device before changing XDP or
 XSK settings
From: netdev-bot+sashiko@kernel.org
To: antonio@mandelbit.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 janislacis06@gmail.com, kurt@linutronix.de, joe@dama.to,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Sun, 29 Nov 2026 00:37:09 +0000
Message-ID: <179591262958.3135.1982212772873974426@kernel.org>
In-Reply-To: <20261124235723.1135808-6-antonio@mandelbit.com>
References: <20261124235723.1135808-6-antonio@mandelbit.com>
X-sashiko-severity: High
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In drivers/net/ethernet/intel/igb/igb_main.c, igb_xdp() calls
  pm_runtime_get_sync() at line 2950 and throws away the return value.
- [Medium] igb_xdp() in drivers/net/ethernet/intel/igb/igb_main.c now
  calls pm_runtime_get_sync() (line 2950) while its callers hold RTNL.

--

igb: resume the device before changing XDP or XSK settings

This commit wraps igb_xdp() in pm_runtime_get_sync()/pm_runtime_put(), so
XDP program and XSK pool changes run against a resumed device. The goal is
to stop igb_xdp_setup() and igb_xsk_pool_setup() from seeing rings that
don't exist yet, or NAPIs that aren't enabled yet, while __igb_resume()
rebuilds them without RTNL.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 25941a6e25b9f..83c88169840ab 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -2942,16 +2942,28 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
>  static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
>  {
>  	struct igb_adapter *adapter = netdev_priv(dev);
> +	int err;
> +
> +	/* The rings only exist while the device is resumed, and resuming
> +	 * rebuilds them without RTNL
> +	 */
> +	pm_runtime_get_sync(&adapter->pdev->dev);

[Severity: High]
What happens here if the runtime resume fails? The return value of
pm_runtime_get_sync() is thrown away. Nothing checks netif_device_present()
before igb_xdp_setup() or igb_xsk_pool_setup() runs.

Say __igb_open() fails during the resume, for example with -ENOMEM from
igb_setup_all_rx_resources() or a failure in igb_request_irq(). By then
__igb_resume() has already run igb_init_interrupt_scheme(), so the
q_vectors exist and num_rx_queues > 0. But every error label in
__igb_open() comes before this:

drivers/net/ethernet/intel/igb/igb_main.c:__igb_open() {
    ...
	clear_bit(__IGB_DOWN, &adapter->state);

	for (i = 0; i < adapter->num_q_vectors; i++) {
		napi = &adapter->q_vector[i]->napi;
		napi_enable(napi);
    ...
}

So the NAPIs still have SCHED/NPSVC set from netif_napi_add(), and the
descriptor memory has been freed. __igb_resume() also returns without
calling netif_device_attach().

Closing a zero-copy AF_XDP socket would then go through:

xp_release_deferred()
  rtnl_lock()
  xp_clear_dev()
    igb_xdp()
      pm_runtime_get_sync()          <- resume fails, ignored
      igb_xsk_pool_setup(pool == NULL)
        igb_xsk_pool_disable()
          igb_txrx_ring_disable()
            napi_disable()

The check in igb_xsk_pool_disable() still passes:

	if_running = netif_running(adapter->netdev) &&
		     igb_xdp_is_enabled(adapter) &&
		     qid < adapter->num_rx_queues;

Wouldn't napi_disable() spin forever with RTNL held, since that NAPI was
never enabled? Before that, igb_txrx_ring_disable() writes TXDCTL/RXDCTL
on a MAC that was reset and handed back to firmware. If napi_disable() did
return, igb_txrx_ring_enable() would refill rings whose descriptor memory
was freed.

For XDP_SETUP_PROG add/remove with the interface up, igb_close() does
nothing on the non-present device. igb_open() then runs a full open on the
device that failed to resume.

The commit message says the device is resumed "as ethtool does". However,
both __dev_ethtool() and ethnl_ops_begin() check the device after
resuming:

net/ethtool/netlink.c:ethnl_ops_begin() {
    ...
	if (dev->dev.parent)
		pm_runtime_get_sync(dev->dev.parent);

	if (!netif_device_present(dev) ||
	    dev->reg_state >= NETREG_UNREGISTERING) {
		ret = -ENODEV;
    ...
}

Should igb_xdp() check the same way? Returning an error on the pool
teardown path may not be enough on its own. xp_disable_drv_zc() WARNs in
that case, and the pool's DMA unmap would be skipped. The disable path may
still need to do its software cleanup when the hardware isn't resumed.

In this tree a failed resume doesn't set power.runtime_error, so each later
pm_runtime_get_sync() retries the resume callback. The direct trigger is a
failed resume inside igb_xdp()'s own pm_runtime_get_sync(). The last patch
in the series ("igb: only allow runtime PM if the device can wake up")
doesn't change igb_xdp().

[Severity: Medium]
Can this deadlock with a runtime suspend that is already in progress?
Every caller that reaches ndo_bpf here holds RTNL:

  dev_xdp_attach()
  xsk_bind() -> xp_assign_dev()
  xp_release_deferred() -> xp_clear_dev()

The igb runtime suspend callback takes RTNL after the PM core has set the
status to RPM_SUSPENDING:

igb_runtime_suspend()
  __igb_shutdown()
    cancel_work_sync(&adapter->rtnl_resume_task);
    rtnl_lock();

While the status is RPM_SUSPENDING, rpm_resume() for a synchronous caller
on a non-irq_safe device waits uninterruptibly on power.wait_queue. The
pm_wq worker waits for RTNL, and the igb_xdp() caller holds RTNL while it
waits for the suspend to finish. Lockdep won't report this.

The commit message mentions this ("closing an AF_XDP socket or changing
the XDP program is now one of them"). The same cycle already exists for
ethtool ops and for igb_open()/igb_close().

Before this patch, igb made no runtime PM calls on two paths:
AF_XDP zero-copy bind and teardown, and XDP program changes when the
interface is down or the program is only swapped. Both paths can now reach
this hang. The last patch in the series only limits when a suspend gets
scheduled. It doesn't remove the rtnl_lock() from the suspend callback.

Is there a way to avoid the synchronous resume under RTNL on these paths?

> 
>  	switch (xdp->command) {
>  	case XDP_SETUP_PROG:

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261124235723.1135808-1-antonio%40mandelbit.com
