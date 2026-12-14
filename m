Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0831F606A32E
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 16:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=jZ5J36aP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNvybTrA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D5A5880DC2;
	Mon, 14 Dec 2026 16:15:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JjzGcw5qMeM9; Mon, 14 Dec 2026 16:15:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E4D4E80DCE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797264920;
	b=cgflG+CZQ285qBTD7KEXEm4ZL+uAqzU3tku5TNhEwWi+8Ks+FeX8uGwGui3sYGvDatQW
	 ArfR5olIcf7SZqLpLoXuUHjxSN8tMkL+83CWf9TrwwfewdtkdyIdsnGBDIQpVbOMX1GjC
	 dZOMS0MkxNcUit8T3gfstz2ElTOsIIQ6feoM9oHD4F8id8nu8sLg502B0VYVU+HyOdEKX
	 YC38pDv4pdjhWHHFmoMlj4yCt3KV6BDPsQhh1sn8+aGAQ0TR4gekYa493RPBeGqbigKUk
	 JSIsOceTA/00mx9G/Kez9tX38aM185g28WV21fmgN79UqlDpFB864lD3tt/7OT4T3oQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797264920;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9AplJFhwh8yvExqDsbdjFCF3+FHHiTDydjtEcWd0Ds0=;
	b=Efhw3NJ2neZurhSnLrqTSxbTE0Ksm+BKklTQpUCW+OsTnQ45+LGz/Gnx374Isseko+VG
	 +Z/grJeQfKmF5c6Ec8c3dsVfuN5fvaFfEylP/5zySxnS7SQFvuXfAiAvrSNev6zSBvCdD
	 9iZGYxQkANfCTk9bNOoQaDdUi/QBcip9oquyCE20hFmBN1pWJDYoP5BZibHQpicC1I7qP
	 TXJb7pFWamZQBuVuEEbAPWpKEUcVGxWoxs7jRuww2oz1zEXkRAqbjwhJldQ/ig+xT9boS
	 4zirDg44bTWNPeKVVZDUnMERHkj/VbSyS6akY3S+Mmfuleqf88tNucoiZoR24p1BwaA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797264919;
	bh=9AplJFhwh8yvExqDsbdjFCF3+FHHiTDydjtEcWd0Ds0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jZ5J36aPdSRpK+2FZbgVYeps2lyLKVmSCcuQfKO/RTCLuDjvySIrbo/3WdHmitN/o
	 Vtr/sRyvaY99eUk0vtqeOjKbcyDp0R+Ix53oXhBJ0lG4JcAbXMJ80w787sF6FpOR7X
	 Xx1TCa56E/tg1HGLU8NqCvyWdMGJyAqzihtd0Wi9YMXun4O9AHcGtgnFD/NfL/hjRi
	 8jV6yzv7bSS2zkwsa0g+Wh+tDM1YmkUnZQEpcBWICMbaFoUTHrvUeaTyCtgSJdfU7f
	 6o3GntEm3AmtdcMEHaFmmfIIrZQpDFfFlG7iqo2nC0wZrG5Swas6wFrsQG9jrq2Y4J
	 bRyEu0Kpm2uIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E4D4E80DCE;
	Mon, 14 Dec 2026 16:15:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BE6361BF
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 16:15:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AFD4E4056B
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 16:15:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q3aepI_c04HQ for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 16:15:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B4A5C40560
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=gNvybTrA
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B4A5C40560
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 16:15:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B12B740BE2;
 Mon, 14 Dec 2026 16:15:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28BF21F00936;
 Mon, 14 Dec 2026 16:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797264916;
 bh=9AplJFhwh8yvExqDsbdjFCF3+FHHiTDydjtEcWd0Ds0=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=gNvybTrAX01Ju9kPxZMwoA/DV+DrGM+bp2vgSn8xC8O0fJkXetOmI55YLPrwzuU9C
 UStqzh/IN8V5/ykE5MZROFJACnADkPDRG9TmM1aOvyrDcz/4FBKI6L4SU+zd8zThFd
 uS4YUb2GX8F5vtdnacnJYx0KJks4xLRUdptmhR809Ln2dd71iwyu+7ImxPkG/qrl0X
 i+HCjR3rvNDWo1Tw2VHeHOoTAi62r0HZbvMLClCWL+MFXgOrKsIWq4/ktKmzsPSRrD
 8xThKcpCo+uYhIeYlA6Ye/ji+ohapsqvAJ2ZaOvjVDu8C8cuf6VFX9/XbVE8UlcTYl
 /954Dt45OXnbA==
Subject: Re: [PATCH net v8 1/6] igb: don't wait for RTNL when runtime
 suspending
From: netdev-bot+sashiko@kernel.org
To: antonio@mandelbit.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 janislacis06@gmail.com, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
 john.fastabend@gmail.com, sdf@fomichev.me, sriram.yagnaraman@ericsson.com,
 kurt@linutronix.de, maciej.fijalkowski@intel.com, hkallweit1@gmail.com,
 joe@dama.to, rafael@kernel.org, sven.auhagen@voleatech.de,
 netdev@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 14 Dec 2026 16:15:14 +0000
Message-ID: <179726491466.3136.1758559415457845252@kernel.org>
In-Reply-To: <20261210153450.1913294-2-antonio@mandelbit.com>
References: <20261210153450.1913294-2-antonio@mandelbit.com>
X-sashiko-severity: Low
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] igb: igb_rpm_retry_task() can wake an already runtime-suspended
  device

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but igc (the
  driver derived from igb) has the same runtime-suspend/RTNL ABBA…

--

igb: don't wait for RTNL when runtime suspending

When runtime suspending, __igb_shutdown() now uses rtnl_trylock() instead
of rtnl_lock(). If RTNL is already held, it returns -EBUSY and schedules
a work item that resumes and releases the device so a new suspend is
attempted. This avoids a deadlock between an RTNL holder waiting for an
in-progress suspend and the suspend waiting for RTNL.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 131df3e09ba14..2fb9615d3bab3 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -9500,7 +9503,18 @@ static int __igb_shutdown(struct pci_dev *pdev, bool *enable_wake,
>  	u32 wufc = runtime ? E1000_WUFC_LNKC : adapter->wol;
>  	bool wake;
>  
> -	rtnl_lock();
> +	/* The PM core marks the device as suspending before a runtime
> +	 * suspend, and an RTNL holder resuming it meanwhile (e.g. ethtool)
> +	 * waits for the suspend to end: waiting for RTNL here would deadlock.
> +	 * Only try to take it: -EBUSY keeps the device active, and
> +	 * igb_rpm_retry_task() schedules a new suspend.
> +	 */
> +	if (!runtime) {
> +		rtnl_lock();
> +	} else if (!rtnl_trylock()) {
> +		schedule_work(&adapter->rpm_retry_task);
> +		return -EBUSY;
> +	}

[Severity: Low]
Can igb_rpm_retry_task() end up waking a device that has already been
runtime suspended again?

When rtnl_trylock() fails, __igb_shutdown() queues rpm_retry_task with
schedule_work() and returns -EBUSY, and rpm_suspend() puts the device
back to RPM_ACTIVE. If the RTNL holder is one of the paths that took a
runtime PM reference (ethtool, igb_open(), igb_close()), its
pm_runtime_put() runs igb_runtime_idle(). That arms a new suspend
via pm_schedule_suspend() 5 seconds later. The new suspend runs from
pm_wq, independently of the system workqueue the retry was queued on.

If the retry work is delayed past that point, the second suspend can
already be in RPM_SUSPENDING or RPM_SUSPENDED by the time
igb_rpm_retry_task() runs. pm_runtime_get_sync() then waits for the
suspend to complete and calls igb_runtime_resume() ->
__igb_resume(dev, true). That brings the PCI device back to D0,
reallocates the interrupt scheme and rings and resets the hardware,
only for pm_runtime_put() to schedule yet another suspend. The resume
also runs without RTNL, so it reopens the existing RTNL-less
__igb_resume() window for no reason.

The timing is unlikely, and the end result is only a spurious
wake/suspend cycle. Still, the retry seems to only need to kick the
idle check while the device is still active. Would something like
pm_runtime_barrier() followed by pm_request_idle() work here?
pm_request_idle() only queues an idle request when the device is
RPM_ACTIVE, so it would never resume an already suspended device.

[Severity: High]
This isn't a bug introduced by this patch, but does igc have the same
runtime suspend vs RTNL deadlock? Nothing in this series touches
drivers/net/ethernet/intel/igc/.

igc_runtime_suspend() calls __igc_shutdown(pdev, NULL, 1), which takes
RTNL unconditionally while the PM core has the device marked
RPM_SUSPENDING:

drivers/net/ethernet/intel/igc/igc_main.c:__igc_shutdown() {
    ...
	rtnl_lock();
	netif_device_detach(netdev);
    ...
}

Meanwhile, RTNL holders can resume the device synchronously. One example
is dev_ethtool()->__dev_ethtool():

	if (dev->dev.parent)
		pm_runtime_get_sync(dev->dev.parent);

Another is __igc_open() with resuming == false:

	if (!resuming)
		pm_runtime_get_sync(&pdev->dev);

__igc_close() does the same when suspending is false, and
ethnl_ops_begin() follows the same pattern for ethtool netlink.

Because the status is RPM_SUSPENDING, rpm_resume() waits for the suspend
to finish, and igc_runtime_suspend() waits for RTNL. Wouldn't both
threads hang with RTNL held, as in igb before this patch?

The suspend is scheduled via pm_schedule_suspend() from
igc_runtime_idle() and from the watchdog when the link is down and
runtime PM is enabled. Local users can issue the ethtool queries.

igc already has the matching resume-side handling, since __igc_resume()
only takes RTNL when !rpm. That suggests igc shares this history with igb.

Should igc get the same rtnl_trylock() handling? If not, could the commit
message say whether igc is affected?

>  	netif_device_detach(netdev);
>  
>  	if (netif_running(netdev))

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210153450.1913294-1-antonio%40mandelbit.com
