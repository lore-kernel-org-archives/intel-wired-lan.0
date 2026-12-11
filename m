Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7410F606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 15:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nsucsGbx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J52Ewu01
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5182F40BB6;
	Fri, 11 Dec 2026 15:35:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4rV7syKROGnH; Fri, 11 Dec 2026 15:35:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 785F140BB9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797003320;
	b=iiZ29dA3/0yMxS7KCquYVpfKTvV61dwNBXWFg1uOOh2SJYvQbzSb8LTHu6adWnc1Z+I8
	 xrhUxP1+mAXs77UoSTbkxEBOm5co2jF8ZEoHtC3RMNbPUTG0TPaJvQrI2GDNsgKXHAAQ+
	 j4HYSTF5otiuF42tZ1OJcecXXi1uV3oXyvQUwyVs1mj5bXpEAYpOCVN5Wv0z8M8Zg6+cY
	 oxcvSf1poT2CcS3zZQ5EJ56TPEE2qw+D4gm6ih7qSQzsRCHAHb+s2KS/5UyWJTcmZZ33I
	 QmQhVqxBshaA4DChc7OCypf7I0KA4GRYB9XovEpwMwPRIekqKcvRPM/AqLFAFB3QayQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003320;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=1jBiMe9Yl44ImRs6xfyozS5psy/jPmA/NqN/7ncI2Bs=;
	b=K0HbZ/vag9TiC19HD6Yq100xX2Q68HmkcG93ahehvz+aLatYT4isM1J2Fr6A5zS/8LiX
	 6VVlgaVtWKcexG5tpb/7MtsJkJ2gmPFr8w9qIoC9rGcvhDyQkIsf23n9UPO0JWZKK3QZl
	 8M7ALIDrXAreiiwOKXXYD/0Ihhv01CQf/c2B/ZxQLMP6ksbkWdwhAHxmMjIrk38WrFmyu
	 wWjPO5rUN0FTu9jJMxwnBDBuOGkW9aUdabDsjCkqtr+iqAIlgEh5DK5u8op7ajINdm4Eg
	 Csfinr5QmO5NRJp6Ca1ayOwiezW8rzdqnfhUF9XRly1ctdsVXocBwrGDcNVkR6mGtuw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797003320;
	bh=1jBiMe9Yl44ImRs6xfyozS5psy/jPmA/NqN/7ncI2Bs=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=nsucsGbxTFSkxdZAs0s8S+I6o/zwwtpRe+bJFLjMPpwyXxdTASjc+rifDrOKNIvXN
	 HOhjsVGtc4Blz55XDYvgJ9KpoX+oToY8x4ZOCypqHdO9kDgV25P5bY7DDEMnBc9qfh
	 xODTajvcsjBVWtTDRS7eRBaqd2xTRAKPiIUzJ5wSdB5JwKQl6wAVi/MRpLPVJZpx/Q
	 sG1EN/bgsWEUznldJ2Ko0GAs4ctuGsCkQajTICoYx54b1oGRTxricq98zYk50jHZxc
	 IXe2ejDwW6Rp3OIRCjaknwcrDS9G9anwIorPHYyPek6deZmrBsHmQCPkHOEMTmnLPk
	 ZXHDMVgjfXERQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 785F140BB9;
	Fri, 11 Dec 2026 15:35:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EAD1B2FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DCF8540185
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s7ts6zgmG_Lw for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 15:35:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E1F704007C
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=J52Ewu01
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E1F704007C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C25876371E;
 Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BC021F01563;
 Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797003314;
 bh=1jBiMe9Yl44ImRs6xfyozS5psy/jPmA/NqN/7ncI2Bs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=J52Ewu01bZHb0x3Zs474HGiGCwtIluet1DoiCb7qb+E5SWxpkaldYyZK8Pj/QQVgB
 89IYkXMHTB6MN6EFEN8+XQ8XnyEaZ8mZi/Ho5G0lzIwsk7D8HS2Mh9hjePnV0bqyeZ
 TfJKfcblFFCSqiAM7PMTs8fNsEEVCWbEZH7ru4/ifuiqEjowh2eLprfB/zWHI5cClr
 Rp1arkfHRecnv7k1DTmgGxW+Fnqh38HHL0MOLPScqhUZOK56eSeYi8/6q5OL+u5y1E
 iuwqcs1Axx4MGx/kXj4VTh5oHgtQssA9t8wTV4WwjI9vwsQO1wPssZlV4q4X3rT+/n
 ICvuHd9M5FxVA==
Message-ID: <sashiko-outbox-263837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v8 6/6] igb: only allow runtime PM if the device can
 wake up
To: "Antonio Quartulli" <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210153450.1913294-7-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-7-antonio@mandelbit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 15:35:14 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] igb: TOCTOU race between pci_dev_run_wake() check and
  igb_runtime_suspend()
--

commit 4b371c361ad5a5eced376c561f667c399da24e33
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: only allow runtime PM if the device can wake up

This commit adds igb_schedule_runtime_suspend() to check
pci_dev_run_wake() before calling pm_schedule_suspend(), avoiding runtime
suspend on devices that cannot signal wake-up from D3.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 2907a78b97c9b..8bd2f504be38d 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -5658,6 +5658,15 @@ static void igb_watchdog(struct timer_list *t)
>  	schedule_work(&adapter->watchdog_task);
>  }
> =20
> +/* A device that can't wake up wouldn't notice the link coming back while
> + * runtime suspended
> + */
> +static void igb_schedule_runtime_suspend(struct igb_adapter *adapter)
> +{
> +	if (pci_dev_run_wake(adapter->pdev))
> +		pm_schedule_suspend(&adapter->pdev->dev, MSEC_PER_SEC * 5);
> +}
> +
>  static void igb_watchdog_task(struct work_struct *work)
>  {
>  	struct igb_adapter *adapter =3D container_of(work,

[Severity: Low]
Can pci_dev_run_wake() become false between this check and the actual
runtime suspend?

On a device that can wake up from D3hot but not D3cold, root enabling
d3cold_allowed via sysfs can race with igb_schedule_runtime_suspend():

CPU0                                  CPU1
igb_schedule_runtime_suspend()
  pci_dev_run_wake(pdev) -> true
                                      d3cold_allowed_store()
                                        pdev->d3cold_allowed =3D 1
                                        pm_runtime_resume(dev) /* no-op */
  pm_schedule_suspend(dev, ...)
  ... (5s later) ...
  igb_runtime_suspend()
    __igb_shutdown() -> 0
  pci_finish_runtime_suspend()
    pci_dev_run_wake() -> false
    __pci_enable_wake(..., false)     <-- D3cold without wake-up

Because runtime_status is still RPM_ACTIVE and no suspend timer is armed
when d3cold_allowed_store() runs, pm_runtime_resume() returns immediately.
igb_runtime_suspend() does not re-check pci_dev_run_wake(), so the device
enters D3cold without wake-up and misses link-up until manually resumed.

Re-checking pci_dev_run_wake() in igb_runtime_suspend() and returning
-EBUSY would close this window, since a d3cold_allowed_store() arriving
once RPM_SUSPENDING is set waits in rpm_resume() and immediately resumes
the device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210153450.1913=
294-1-antonio@mandelbit.com?part=3D6
