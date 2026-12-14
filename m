Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A775A606A696
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 16:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=lBPmqP4K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dkkOwvG+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8BB4980DC2;
	Mon, 14 Dec 2026 16:15:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aAhAWoOXNK55; Mon, 14 Dec 2026 16:15:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BFACA80DF6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797264929;
	b=fJhZQwkSNU0FHszPM9pGspi5Rp9UnACAN9MRePzJdNByUvDVv8Lrto9adM+MdAwl9nQK
	 xUwqAJl0MvqUVk5AjBQrIxPA9T2cO/y5hKRaH/1CgOlaRjDsgintr31wSXF9OA8pvQAhN
	 vPkB4OGABklraJVQ82qFwDFChYSiyUc9J/JT9pOys3eKp7bqZjttAGlYWvrRNeoh1sNym
	 U7Eps94AZgWQCdtZUuWbP1Kp7awyJm2rFJah6fgMhkHFdXR8C+94SkzmCvJ0s92PwciG6
	 xjXsQXW5gzh0SXzPyHNHT85btte5x4/UkOIh+iij4srakQrZXdLL+xEILMETbI1SMOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797264929;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9MOt7twsElrgEeySyaxgTb7qvOGlqRuiRptDN+7eqBM=;
	b=h38PrdFgUdBlg9Q86oLfvOcTnuTqrDsbdX31vms5QViuh1ezm4HrVULxBMNTozfMFC3f
	 Nheb3QERb6HKa/RpGnrDUQvgArNWnWqz/2iCTPtGqy1EBxTpn708fX8+ygEsCzFKPesNc
	 eOBJrcvrE82AMQjyxeY1oo7ZT/d38o6xP8f+PagQCCnC0BzwhRHluuWA4z2knqOTb7/HG
	 p+84dR2mFY2hesHaUT6MWQXBVFqcz1MarLx4qBOdyHNOl5GcaH44HXn5K7m+kwoBUW4PO
	 TD2fT6NcvOEhMTFApkfxRDM8vGXE80tAHl6TaNTv9rdWFlpY+ynDN8uImnHVzPkDmvw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797264929;
	bh=9MOt7twsElrgEeySyaxgTb7qvOGlqRuiRptDN+7eqBM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lBPmqP4KEM0fNVd1FOsLPhMOhR6eNrLSPPi8RSNFlCGmWBaM5BsYsWxCYqE/avZ0I
	 H1inUvUZBXlor91mmX5dED4eWFDK6Zt6y/6Vf25UQ34o8b7mccAyZyxryrEjVLTFtq
	 zuiBHkJLz8unUUqEtZKNLxyeSSxIKfYZ51Pvn1753xc10iIlBHvrkuFZ324fhw123O
	 7UcfBM2Kpu2gz7hkXghJF1oqD3bSUHY/94f0JFiZ+0nVuGCPX7rR3n9VOjYiyhQEDF
	 Vc3fYJxLb5K49/Rx+1uoG+JlA/Sx2ytvrLvYh7FG3I2cVvCHYV0wZZzo3dONkfFBjd
	 IJ0zcxouK5i8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BFACA80DF6;
	Mon, 14 Dec 2026 16:15:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 651411BF
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 16:15:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4B6B540118
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 16:15:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZSEF-__Au4q1 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 16:15:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 688B34008C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=dkkOwvG+
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 688B34008C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 16:15:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DC710450D4;
 Mon, 14 Dec 2026 16:15:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 564511F01568;
 Mon, 14 Dec 2026 16:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797264926;
 bh=9MOt7twsElrgEeySyaxgTb7qvOGlqRuiRptDN+7eqBM=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=dkkOwvG+ttMd6fvciJlKZIu55cl2RMu/CDBchsFZfel30GVnxRbju0PvDp3dnvuwV
 U8EbIEb575pjE2/Dv9KCxbMY3hK/Yp/L6bPzg0LqN5xFLtSrBEKagFeB+CA+AhQ0wq
 ePiVZJqeP3PkhjRM36fSLGQ+r2uRQJmMu6jCKke7SiLaMie67SgLFKM1Qyyd8f0zhF
 NXGhG9OK/8AtFqGBxGG7FBKq7rCeMaD/OZoOk3E7XDcUrKJXIxr8Y1+cOV5o0qln2b
 b6trWSejF5x8ONMS56haQbn/BrtD6pYkfISvFS7eAz9Egti1H0LuGR4KaoS+XuJ8w2
 /gDoTmWkQ4lHg==
Subject: Re: [PATCH net v8 6/6] igb: only allow runtime PM if the device can
 wake up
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
Date: Mon, 14 Dec 2026 16:15:24 +0000
Message-ID: <179726492490.3136.13972234952777317949@kernel.org>
In-Reply-To: <20261210153450.1913294-7-antonio@mandelbit.com>
References: <20261210153450.1913294-7-antonio@mandelbit.com>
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

- [Low] The comment this patch edited in __igb_shutdown()
  (drivers/net/ethernet/intel/igb/igb_main.c) says that…

--

igb: only allow runtime PM if the device can wake up

This patch adds igb_schedule_runtime_suspend(), which schedules a runtime
suspend only when pci_dev_run_wake() is true. The watchdog task and
igb_runtime_idle() now call it. Devices that can't signal a wake-up from
D3 therefore stay active and still notice the link coming back.

Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 2907a78b97c9b..8bd2f504be38d 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -9612,7 +9620,7 @@ static int __igb_shutdown(struct pci_dev *pdev, bool *enable_wake,
>  	 * suspend, and an RTNL holder resuming it meanwhile (e.g. ethtool)
>  	 * waits for the suspend to end: waiting for RTNL here would deadlock.
>  	 * Only try to take it: -EBUSY keeps the device active, and
> -	 * igb_rpm_retry_task() schedules a new suspend.
> +	 * igb_rpm_retry_task() schedules a new suspend if it can still wake up.

[Severity: Low]
This isn't a bug, but the comment gives only one of the two conditions
for rescheduling the suspend. Should it also mention the link state?

igb_rpm_retry_task() doesn't schedule anything itself. It calls
pm_runtime_get_sync() and pm_runtime_put(), and the put runs
igb_runtime_idle(), which only reschedules when the link is down:

igb_runtime_idle() {
    ...
	if (!igb_has_link(adapter))
		igb_schedule_runtime_suspend(adapter);
    ...
}

If the link comes back up during the retry, no new suspend is scheduled,
even on a device that can wake up.

The comment above igb_rpm_retry_task(), which this patch also edits,
gives both conditions ("if the link is still down and the device can
wake up"), so the two comments now disagree.

Perhaps something like "schedules a new suspend if the link is still
down and it can still wake up", or just a reference to
igb_runtime_idle()?

>  	 */
>  	if (!runtime) {
>  		rtnl_lock();

[ ... ]

> @@ -9782,13 +9790,13 @@ static int igb_runtime_idle(struct device *dev)
>  	struct igb_adapter *adapter = netdev_priv(netdev);
>  
>  	if (!igb_has_link(adapter))
> -		pm_schedule_suspend(dev, MSEC_PER_SEC * 5);
> +		igb_schedule_runtime_suspend(adapter);
>  
>  	return -EBUSY;
>  }
>  
>  /* Resuming and releasing the device runs igb_runtime_idle(), which schedules
> - * a new suspend if the link is still down
> + * a new suspend if the link is still down and the device can wake up
>   */
>  static void igb_rpm_retry_task(struct work_struct *work)
>  {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210153450.1913294-1-antonio%40mandelbit.com
