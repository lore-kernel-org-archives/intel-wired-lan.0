Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAD2606A68E
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 22:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=DHKF7GKF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrFTX4Si
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E0FD0810D9;
	Tue,  1 Dec 2026 22:20:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ssbPdrscVXM7; Tue,  1 Dec 2026 22:20:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 17E0F81EBD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796163649;
	b=F5Lmy3WINFMNgIadC6iqt/7RYUC9+IQrMZz9qWk1EH5O3VCQyaURp+M2mkWMKmph2SQ/
	 KpPqU04u3tt0YFI2KZbSWldJIKtxNdrSjpQ6YSTDRh0I/Czv7E7wFm6J7NmJo4keY5A4c
	 2QxARPl4/1dx0krH3N/ZNoaRU4anHxATfWntWFbRl/gHqnVLizl2XajRJ5/FONNhOyy7r
	 N1foux/S8Ayd+Qgf1f06PlSX9dG2b+DoSt0Y2/Wq2t1C3eG35qOXvA4eE6mtV8EdGByST
	 CgtATkhZBkdS43vmhqw3CFFvGIPplsG/omyKdq5Jy/gEwhW8kr5GeNuj6aaXNkvDhPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796163649;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3WekwQJ8dtQCQ+jyzGlDKj/BuZ5CX0HMswr9scOz5N0=;
	b=qgDwfbrtcjWFh+IKX2Q1Ni/Q7+rJq1d8iqsP94DDweRhJj1dw1hz7/jBjwJUGP1JXdmF
	 ZkD/cyS1p31r0hjgliGfnb8Y1EvfDtg4nagyY4JJ8ifdJJXBInuHFvXpGIW9rq276pbAF
	 VPGRy+Omqlti/yaEuUpOK9J8ry7KW602V7uL1TyOpYc1l4f5jNivoSHEps3NiPg+5A/Of
	 h2fNVfmfhtvm2IJmbvfu80r+fYmy5uztfWCzU1+62ZAE7B1WjIylk/WK/tCRlnDWNubU7
	 eg2+y4WN1tF0eCyvZUrMWFQdYm/wwcrBLW4pA1mCZhsp0C8sk87r6lNjWTwwbNPaF+Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrFTX4Si;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796163649;
	bh=3WekwQJ8dtQCQ+jyzGlDKj/BuZ5CX0HMswr9scOz5N0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DHKF7GKFBnWBeTYAA8TqmRfMToH1PyijaJ0qWv60pTSRiBK3+d8ep3h0LupMqDm+r
	 zNPJ88VHhnTzSJd2ovgoApavdLB8SEmQmZ46MyfscanKupiCx7AcITz9KSRAGF/b0s
	 WVG70nZGvmXmlUCL4arPnyoFp8HLPZ/lIeBckuujYXSz8udereX4GZNLyHiXMPvxFB
	 z1321jf/o+9enSl3sVAkM0B12V9QE8uO1X4AA7808h3Y5VakCwL5EWdsmIKcBzm32X
	 iQXMvEjEPnmpL9hykfh3H0KuZByzO1OrbvIvUbryWQJFxO/NKnqs/Uqre4sqWIwsXA
	 iiI4Q+hYUMvAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 17E0F81EBD;
	Tue,  1 Dec 2026 22:20:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 695CFAFC
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:20:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4FF1D81EC4
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:20:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W0XqaPhQYspY for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 22:20:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5425781EC6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=TrFTX4Si
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5425781EC6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 22:20:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 229176207A;
 Tue,  1 Dec 2026 22:20:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C8591F000C1;
 Tue,  1 Dec 2026 22:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796163644;
 bh=3WekwQJ8dtQCQ+jyzGlDKj/BuZ5CX0HMswr9scOz5N0=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=TrFTX4Si7hto8znmwGa1+smNZxHX7F+0TeZfTc71lGC6RdVMCgNJ4tjGUlls4h9hf
 Ox9ffe3wSkIaG1aIRPQLrYiEKt4eblSNU1MkbIhCj/gkMtlgokmJVEjkXaUkPWJTjd
 bcalNWU3E+NTQGIy4LDJ3De54JyUAww/WaUdUywVm/FcJk1aDDzfny5WmXiaNSoU2J
 dlRoq89TRHytRNApeLjPaOhingglVVd/7OLZBevD2nTEFPallb9jfctiCNHWCoUG96
 +GMrwCNLs45PdvG6wVl2NSUEewa4121WS7qpKXUaFgjcu9h0M+TYGc2ULejBLNhXzo
 Unp7T1f3IAtuw==
Subject: Re: [PATCH net v6 7/7] igb: only allow runtime PM if the device can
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
Date: Tue, 01 Dec 2026 22:20:43 +0000
Message-ID: <179616364306.3146.1188114987820092843@kernel.org>
In-Reply-To: <20261130213740.3323814-8-antonio@mandelbit.com>
References: <20261130213740.3323814-8-antonio@mandelbit.com>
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
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Two existing comments now leave out the wake-capability condition
  this patch added.

--

igb: only allow runtime PM if the device can wake up

This patch adds igb_schedule_runtime_suspend(), which only calls
pm_schedule_suspend() when pci_dev_run_wake() is true. The watchdog task
and igb_runtime_idle() now use it. A device that can't signal a wake-up
from D3 is no longer runtime suspended.

Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 79652ccbfdf00..bb1ef4320fb69 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -5642,6 +5642,15 @@ static void igb_watchdog(struct timer_list *t)
>  	schedule_work(&adapter->watchdog_task);
>  }
>  
> +/* A device that can't wake up wouldn't notice the link coming back while
> + * runtime suspended
> + */
> +static void igb_schedule_runtime_suspend(struct igb_adapter *adapter)
> +{
> +	if (pci_dev_run_wake(adapter->pdev))
> +		pm_schedule_suspend(&adapter->pdev->dev, MSEC_PER_SEC * 5);
> +}
> +

[ ... ]

> @@ -9764,7 +9772,7 @@ static int igb_runtime_idle(struct device *dev)
>  	struct igb_adapter *adapter = netdev_priv(netdev);
>  
>  	if (!igb_has_link(adapter))
> -		pm_schedule_suspend(dev, MSEC_PER_SEC * 5);
> +		igb_schedule_runtime_suspend(adapter);
>  
>  	return -EBUSY;
>  }

[Severity: Low]
This isn't a bug, but two existing comments that describe this path are
now out of date. They don't mention the new pci_dev_run_wake() check.

The comment above igb_rpm_retry_task() says:

    /* Resuming and releasing the device runs igb_runtime_idle(), which schedules
     * a new suspend if the link is still down
     */

And the comment in __igb_shutdown() says:

    * Only try to take it: -EBUSY keeps the device active, and
    * igb_rpm_retry_task() schedules a new suspend.
    */

With this patch, the retry path goes through
igb_rpm_retry_task()->pm_runtime_put()->igb_runtime_idle()->
igb_schedule_runtime_suspend(). That path no longer schedules a suspend
when pci_dev_run_wake() has become false since the original suspend was
scheduled. The commit message explicitly considers that case.

Could these two comments be updated to say the new suspend is only
scheduled if the device can still wake up?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130213740.3323814-1-antonio%40mandelbit.com
