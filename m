Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C099606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 21:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=rsPHShwV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiHPCSSO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 085EF606A8;
	Tue,  8 Dec 2026 21:50:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9ifNa5SBXWdu; Tue,  8 Dec 2026 21:50:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0D3FC60A8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796766620;
	b=rfhanbdh5guHPVrj9UsgBshEX38TZD3o16TYHJCjtmIdK+iduG9SReIlRK5zAlpF4xeM
	 WLkNJ6F1oC7lHR815JRKQt/KICVfzeE5hXizkjkoFALVY3DPsTLReja6Eqyt8185yHsFx
	 No/grpYBQlcZ0mOC5d+aGN2aK1oturmFJRZE5PWrHQGuehX4wu3o3DBgwU+BeQJ4o9bmh
	 hghbByAj4i6Xa8A3fsojpblltUT7qpfFmiit1IOlsubKkGNh7g6Y2uRmJCAERyrR9hAd6
	 xcmEp96F7xRl395/UkGUXXEAd0cfXgregiEpH5CX6JKB5jMSeSLBQ4EwfsNDS4EU2Pg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796766620;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=55PcZYeTYP2jakEvzeHfSz3bb1IwE/MJKbFGNs9aAVI=;
	b=GwnV8cz5ey5eCkouf7nXxNCAiffngVNhws9pS0njOFdhX/IJJbHYI5eLHHGsSi4u2Be3
	 cjAKuOX4UMjDJGVtMAKrFdZLOw2l3R1cLWufk1roOJt6Ti2LuAqkQa3SjACHQWxUTmSWC
	 thMJttlLtzKCYkJy/AHD2ZoWlot0oadeZqRNKGaFxoOOJzJp31CEiTHvHGiAa/eo3uuh9
	 ZtchveocP9fDQ1oXEuQgYKBfw42otiMbUSfQUubov7CgEyBdn5eD6loiS6Wzt1gt84++e
	 zWStzpOEqblhmM8d0DvXJ0XeLLa1R8ACIRgf3LTMTRBnO7GRWlOTNCjXEuyc8VM5KnQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796766620;
	bh=55PcZYeTYP2jakEvzeHfSz3bb1IwE/MJKbFGNs9aAVI=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=rsPHShwVftX/7wc2oPlEWiz1f6tkcFuSuQXZJiJBxKye8j5BL2eK7QWhp6DATxLMD
	 0SKkObq0N9l/19aG0NdT3lBQKSftnFRobPY0iamL9qyIrclOWhwl/HXxEuq5jUhHVr
	 9tLuGL6Pd7F87WXSO8ur86a2m9jJgbxa5BYswcvxchek2oXUHasEznRD517tcAkaOk
	 qzJtGbP98MfP/xKaNodT1yGlwapbJ3Z8Q2pCu7U+RzglRTcpKmWM2MAw0Z5VjXBoat
	 4Jss9+lLx9pU04LLQGiRr2UXTkz/2V73riM9isfkjr7pW6zfsm2B9t9t1e+LPENKuB
	 3FnxpkaS8phvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0D3FC60A8D;
	Tue,  8 Dec 2026 21:50:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A2364317
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 21:50:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9481340588
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 21:50:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rAWXvuFqrJla for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 21:50:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7202940580
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=ZiHPCSSO
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7202940580
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 21:50:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C510C609D7;
 Tue,  8 Dec 2026 21:50:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E86E1F00936;
 Tue,  8 Dec 2026 21:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796766615;
 bh=55PcZYeTYP2jakEvzeHfSz3bb1IwE/MJKbFGNs9aAVI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZiHPCSSOKIJkKde4w6KBcoZJFh4u7FmfeVaybV2AR3AJhJxRPrWWOflMkA50VIHCh
 CMDfliRGwA97pidPwd6HdBwVirWNksc6zvZDimuJ6ntS486f6YBxHL3WgR4775Palj
 haRRswS7ZEe7KFMiXzfjgyLfsZ/kTQqzxrU1CudXklVLoNdB1evpoVjQmtRvzJ/RTW
 2kk/gxYSvK6G5KGQVQW+umRF8fuUW+PhJBj1tuufr2vCp2DxfV7L0ISB4AO+RJTqnY
 RDVfU771nzvi7NZ7RhYlx1EZRGvjZVEjexyJVTMP5ahrvIecaW6oyQiJ4ral4epRhB
 S+Du4mjZgHApA==
Message-ID: <sashiko-outbox-257557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 2/6] e1000e: disable NAPI when bringing the
 interface down
To: "Matteo Croce" <technoboy85@gmail.com>
Cc: bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261204204400.87468-3-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <20261204204400.87468-3-technoboy85@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:50:15 +0000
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] e1000e: double napi_disable() deadlock in
  e1000e_pm_runtime_suspend()
- [High] e1000e: race between e1000_reset_task() and
  e1000e_pm_runtime_suspend()
- [Medium] e1000e: double napi_disable() in e1000e_pm_freeze() on
  suspended device
- [Medium] e1000e: double napi_disable() deadlock via
  e1000_set_features()
--

commit 35f757dd9b3e5ea873ed0f141f614bc01e85609c
Author: Matteo Croce <technoboy85@gmail.com>

e1000e: disable NAPI when bringing the interface down

This commit moves napi_disable() from e1000e_close() into e1000e_down()
and adds a matching napi_enable() to e1000e_up() so NAPI is disabled
whenever the interface is brought down.

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/eth=
ernet/intel/e1000e/netdev.c
> index 996bd6f5fa834..4badd502f3ce6 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c

[ ... ]

> @@ -4329,7 +4331,7 @@ void e1000e_down(struct e1000_adapter *adapter, boo=
l reset)
> =20
>  	e1000_irq_disable(adapter);
> =20
> -	napi_synchronize(&adapter->napi);
> +	napi_disable(&adapter->napi);
> =20
>  	timer_delete_sync(&adapter->watchdog_timer);
>  	timer_delete_sync(&adapter->phy_info_timer);

[Severity: High]
Can calling napi_disable() here deadlock when e1000e_pm_runtime_suspend()
runs on a detached device?

Unlike napi_synchronize(), a second napi_disable() without an intervening
napi_enable() spins forever in napi_disable_locked() while holding
netdev_lock().  When PCIe error recovery fails, e1000e_pm_freeze() detaches
the netdev and calls e1000e_down() while leaving IFF_UP set, and
pcie_do_recovery() then drops its runtime PM reference without thawing.

When runtime PM later suspends the device, e1000e_pm_runtime_suspend()
checks only netdev->flags & IFF_UP without checking netif_device_present()
or __E1000_DOWN, so it calls e1000e_down() again and hangs with
netdev_lock() held.  Any subsequent e1000e_close() calling
pm_runtime_get_sync() under rtnl_lock() then deadlocks the control plane.

Symmetrically, e1000e_pm_runtime_resume() also lacks a
netif_device_present() check, so pm_runtime_get_sync() in e1000e_close()
can call e1000e_up() on a detached device right before e1000e_close() skips
e1000e_down(), leaving NAPI enabled after the rings are freed.

[Severity: High]
Does moving napi_disable() into e1000e_down() introduce a deadlock when
e1000_reset_task() races with e1000e_pm_runtime_suspend()?

On link loss with queued Tx descriptors, e1000_watchdog_task() schedules
both pm_schedule_suspend() and reset_task.  e1000_reset_task() takes no
runtime PM reference and checks __E1000_DOWN before setting
__E1000_RESETTING, while e1000e_pm_runtime_suspend() takes no rtnl_lock():

CPU0 (e1000_reset_task)           CPU1 (pm_wq)
rtnl_lock()
test_bit(__E1000_DOWN) =3D=3D 0
e1000e_dump()
                                  e1000e_pm_runtime_suspend()
                                    e1000e_down()
                                      napi_disable()
e1000e_reinit_locked()
  e1000e_down()
    napi_disable()  <-- spins forever

e1000_reset_task() then hangs in napi_disable_locked() holding rtnl_lock()
and netdev_lock(), wedging the networking control plane.  If runtime
suspend instead fails and rolls back via e1000e_pm_runtime_resume() during
e1000e_reinit_locked(), the second napi_enable() hits BUG_ON().

[Severity: Medium]
Can e1000_io_error_detected() double-disable NAPI if a PCI error hits a
runtime-suspended interface?

e1000e_pm_runtime_suspend() calls e1000e_down() without detaching the
netdev, so netif_device_present() and netif_running() both remain true
while NAPI is already disabled.

Unlike PCIe AER, PowerPC EEH invokes error_detected() without first
runtime-resuming the device.  e1000e_pm_freeze() then sees a present,
running netdev without checking __E1000_DOWN and calls e1000e_down() a
second time, hanging in napi_disable_locked() under rtnl_lock().

[Severity: Medium]
Can e1000_set_features() also trigger a double napi_disable() deadlock on a
runtime-suspended interface?

On PCH2+ devices, requesting NETIF_F_RXFCS while MTU > ETH_DATA_LEN leaves
it set in dev->wanted_features but masked out of dev->features by
e1000_fix_features().  Lowering MTU back to <=3D ETH_DATA_LEN does not call
netdev_update_features(), leaving that feature change pending.

If the interface then runtime-suspends (calling e1000e_down() while
netif_running() stays true), enabling IPv4 forwarding calls
netif_disable_lro() -> netdev_update_features() -> e1000_set_features()
without taking a runtime PM reference.

Because e1000_set_features() checks only netif_running(netdev) before
calling e1000e_reinit_locked(), it invokes e1000e_down() a second time and
loops forever in napi_disable_locked() while holding rtnl_lock() and
netdev_lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204204400.8746=
8-1-technoboy85@gmail.com?part=3D2
