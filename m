Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9B3606A33E
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 01:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Hw3Bxybk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axl8pcJV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A35F8505C2;
	Thu,  3 Dec 2026 01:04:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gEiFNta5jeXc; Thu,  3 Dec 2026 01:04:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B895A5061D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796259852;
	b=pDlK+KapDlpfjfzKrs5nmuXvB5MXinoyJnxSRyEw1T/WZy9t2PzBdo4BDnTbW/ZTxxvr
	 U+9f9lz67nrXwoR4lXGl+8y60+MfcAwX0mxFYMMn8xZ5KtsQLRcKcRJ0FeTSxT/k3gDsK
	 oRywnQLGGKwzqRGoOdMS2ulml5b2bMJHGid8j+9GcvdxY0o7ijY1N+ASwQeNRgWyW+6Wr
	 3t1Sp1tjJUI94/yXq2qzxGC+VSg91jN/8qRcTpTbwdBJcfprkW3DayUJ/07LoxgLA3c6S
	 n1v/Df4pCsrPhcHtCKEfSgCfOWqD90UNBXOwI1OvLxOeflDONA2xsF4Ix0BffM622dg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796259852;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=OGP89q9DZgIQkOR3sjSCVQjrNM//6D4BctaarP7ymbQ=;
	b=hkiezGjM8ife4MObTkIb/csASZQn7UVfBRZCRyzALEJ6bYau1aju0fGk1I2t+q/zj6EE
	 jodJchI7QVSn1AGDz+ShycRBCMXqNkdxcx1U48/Yaan5AfXtsYyGJ8fK28KiCE/TW5k9t
	 /ZyxG28+5ZwyCk7Eb+b1BoMQBer2IdNkACT034s4ErBVTg/N5lghFOSZSQ1TpFUmQwv0M
	 a0zs7xFr2NWQeGZx4ErZUfc9+QfYtFRN4Kp4mBVvi6Ohc0cXCgZibDpE6jTbvop8jrSEO
	 S4fvHYReQvotNLhUQ/TBqH4OPNYrseLYxsmzIkgqeonoOKsK3Fg/qfThXBw7r0JOcfw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796259852;
	bh=OGP89q9DZgIQkOR3sjSCVQjrNM//6D4BctaarP7ymbQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Hw3BxybkN2PLDf4pY2A/M3JvaPUrTe9qtfF3Jk1I63V6m4S3QJ4aQ3nsQlo+L2QUs
	 1wpzFqPuuX1UWOHvLHBCDuAL/BGvyZROyBYExm05foyGumXtrD77LAPqzeV/Y5XPA4
	 bZDBtrAC1f88PaejjlU3P4/gMMV9orzX/aI/Vr00Dpj5X+FFXPtFLzAjF/2YZm8ujP
	 cFVBNT0UZD+kdBUhPlnZ2wFoyh1wR6Wc2qgXNSoygyi1zqgytX6pYRi4gHBuIDuQya
	 nik0q7mACa+kr8VqDDymbNrWL7TFChMzrjius00s8UN5pt3PY+HdWXT5W8GyBGg0Nf
	 z+2wHTNgkgymQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B895A5061D;
	Thu,  3 Dec 2026 01:04:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B9DDC109
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 01:04:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9001A867B1
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 01:04:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CGz7zsjS6uge for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 01:04:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A9935865B9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=axl8pcJV
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A9935865B9
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 01:04:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9472742453;
 Thu,  3 Dec 2026 01:04:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CDCD1F00893;
 Thu,  3 Dec 2026 01:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796259849;
 bh=OGP89q9DZgIQkOR3sjSCVQjrNM//6D4BctaarP7ymbQ=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=axl8pcJVybPRThW9VlxivnhmvXsCxRUxVLdk/atJUuKpWfj1Z93qrQVOl2dJeDinn
 SRMW01ftwegUEBfEL+V76Ap5zO35O3zFIQ41ASomi8K6lJK7YhqE1irRDb2qRzV2CG
 7smLPjVoTrsqnh407k6MNN2bdhZp5nDmZJsIDQQhRDe8cc3N1yIqXLITyihY3RIn67
 MYcvDXZ4++z+c/Vxt2LDJBZLHasg3bGabUshe2IuHNZZnOGds9tzPEVHBKRj1dSDuz
 uB+h/VM8/ZC4k51IIzzDUVc3SIwv+rrDBhtt/GqmYuyl2rWdsiOYCHmIlD0HpWfBlC
 zGD+HeyHShS4A==
Subject: Re: [PATCH net v7 1/7] igb: don't wait for RTNL when runtime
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
Date: Thu, 03 Dec 2026 01:04:07 +0000
Message-ID: <179625984756.3146.12429470298021311101@kernel.org>
In-Reply-To: <20261202002317.3140591-2-antonio@mandelbit.com>
References: <20261202002317.3140591-2-antonio@mandelbit.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new member `struct work_struct rpm_retry_task` goes into the
  middle of `struct igb_adapter`…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the igc driver
  (I225/I226) still has the same RTNL vs. RPM_SUSPENDING deadlock that…

--

igb: don't wait for RTNL when runtime suspending

This patch changes __igb_shutdown() to use rtnl_trylock() on the runtime
suspend path. If RTNL is contended, it returns -EBUSY to avoid a deadlock
with RTNL holders that resume the device. A new work item,
igb_rpm_retry_task(), resumes and releases the device so that
igb_runtime_idle() can schedule another suspend.

> diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ethernet/intel/igb/igb.h
> index 8c9b02058cecb..4250b4d363ea3 100644
> --- a/drivers/net/ethernet/intel/igb/igb.h
> +++ b/drivers/net/ethernet/intel/igb/igb.h
> @@ -586,6 +586,7 @@ struct igb_adapter {
>  
>  	struct work_struct reset_task;
>  	struct work_struct watchdog_task;
> +	struct work_struct rpm_retry_task;

[Severity: Low]
This isn't a bug, but struct igb_adapter has this comment further down:

	/* to not mess up cache alignment, always add to the bottom */

Placing a work_struct here moves fc_autoneg, blink_timer, pdev,
stats64_lock, stats64, hw, stats, q_vector[] and the other later members
to new offsets.

rpm_retry_task is only used on a failed runtime suspend and in
igb_remove(). Could it go below that comment instead? If the comment no
longer applies, it could be updated or removed.

The later patch in this series, "igb: fix RTNL assertion when resuming
from runtime suspend", adds rtnl_resume_task in the same place, so the
same question applies there.

>  	bool fc_autoneg;
>  	u8  tx_timeout_factor;
>  	struct timer_list blink_timer;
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

[Severity: High]
This is a pre-existing issue in a sibling driver, not something
introduced by this patch. Does igc have the same RTNL vs RPM_SUSPENDING
deadlock that this patch fixes in igb?

igc_runtime_suspend() goes through __igc_shutdown() with runtime=1, and
that path takes RTNL unconditionally:

drivers/net/ethernet/intel/igc/igc_main.c:igc_runtime_suspend() {
	return __igc_shutdown(to_pci_dev(dev), NULL, 1);
}

drivers/net/ethernet/intel/igc/igc_main.c:__igc_shutdown() {
    ...
	rtnl_lock();
	netif_device_detach(netdev);
    ...
}

At the same time, RTNL holders resume the device, and rpm_resume() waits
for the suspend in progress to finish:

drivers/net/ethernet/intel/igc/igc_main.c:__igc_open() {
    ...
	if (!resuming)
		pm_runtime_get_sync(&pdev->dev);
    ...
}

drivers/net/ethernet/intel/igc/igc_main.c:__igc_close() {
    ...
	if (!suspending)
		pm_runtime_get_sync(&pdev->dev);
    ...
}

The ethtool ioctl and netlink paths in net/ethtool/ also call
pm_runtime_get_sync(dev->dev.parent) while holding RTNL.

igc_runtime_idle() uses the same pm_schedule_suspend(dev, 5000) scheme
as igb. The trigger looks the same: link down, power/control set to
auto, and an ethtool query or ip link up/down at the moment the delayed
suspend runs. RTNL would then stay held, and later networking
configuration would hang.

This igc code has not changed since 2019, and no patch in this series
touches igc. Would a matching igc fix make sense, either in this series
or as a follow-up, so stable can pick up both?

>  	netif_device_detach(netdev);
>  
>  	if (netif_running(netdev))

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202002317.3140591-1-antonio%40mandelbit.com
