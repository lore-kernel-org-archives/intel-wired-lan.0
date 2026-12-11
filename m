Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2058606A327
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 15:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yAc5gYlL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZcfy2pm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 845B640B8E;
	Fri, 11 Dec 2026 15:35:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EPkuXWIXmY46; Fri, 11 Dec 2026 15:35:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9C32A40B71
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797003316;
	b=mV1L9noKKs6mI0GvL8R7vQyxG9XfUXdVER3QA8i1bSSHy+d+IkEbsws495LMZjiBxJTn
	 LXAOrq9jVLCv3NpXj6sELGk26RKxI4Gt2hXZ0/nvv1qlA9pwcNlrJHpgm6QpYP34ZwoRh
	 0Zbrqgu4mR9cvJ4qWkc+dFsAbxf+hZA3pNltukM04QUzTj3x3nbNPVuNjxBS1lNGu2g8t
	 3LAfDMY0BC7l5VsgFRaaLReOMG9jxde3a9l7U64y6Y0pSOyS53KUlIxC6Guw8KkhwIJn8
	 iRLoOafrp4qMW6ZC6wXLp3JLZUHu7n39OSBfQIndY0yl6/E28AMp2bo4kQw32/kGLsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003316;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=iyU+NWbPI4blmHSRGXkH7HTnxWxlRWKAy7Norpa8T4s=;
	b=swNjWSMLJJWRt5DPNDH8nk75U7EfgNKsasof5z0wszUspakQwk+HhtUr9EylLqt9Ng4P
	 fsAOxZG1WDzg4NF/SUo9Yb1puKG4duEsFdN9VZaUHe5icxC4HTh2xcFIizs/enOp9KlXE
	 gd31qFFUkiiu6OBM5FINAIHMCiM+rRXtlo25bQDf0vSdXp65Qjl44XQUg2zptpy6WHlaZ
	 4wpxIFu00msXGiWbXvFtZSjmQXphqfnszPbXaJc6TLYX+WPMJSKyBUPoPuK+jVG1/4wLu
	 UdGqpQDom19XNUSy9X67qsT1aS8aJDRD72dmQBPb5ulxUReZKA8LNgSJf5hNEzcCYtA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797003316;
	bh=iyU+NWbPI4blmHSRGXkH7HTnxWxlRWKAy7Norpa8T4s=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=yAc5gYlLXv++su/9iaxhnX22Y3lDhPTMkVRxOiQtk34ZLy2ptTJKPtE16qymhmEXz
	 11WqQgeIUQBWUeWxfxIe1AVy1WmTCfaKVvetDsykwXrCtDMrZ4L+8ifg5f52cj9Uys
	 bxV3RgdX46pMYDyF9Gr4gIkVMcCr9rLqFZNMFzgZU/gMMuEkLRfxVPWduNmo0U88h3
	 rW7mM5RBAMPGD4nT/ggti+wh1ZGcq1qBpbwfaCDJUKoIvo6u2jZCoGlwTu51Ya4O2i
	 orWISDn6D2HrWIbmgiNWqBwMVwyEVRLm8XoQpzf1eW3UscyVPIB7vuvDuamePOYKtP
	 RxMDLa7CU3Ikw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C32A40B71;
	Fri, 11 Dec 2026 15:35:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A13FD762
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 86E7A4007C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UmCf_5XaL_Rq for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 15:35:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 99CC440185
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=mZcfy2pm
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 99CC440185
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BE1D0636FD;
 Fri, 11 Dec 2026 15:35:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 572421F01563;
 Fri, 11 Dec 2026 15:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797003311;
 bh=iyU+NWbPI4blmHSRGXkH7HTnxWxlRWKAy7Norpa8T4s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mZcfy2pmViKIcmpfbXmb9c/m7bHBIzD7N5z3FzsuGAqJyZUAyzUkl4lcX6r/zI3/f
 nTxaLnuKf8emXChXqZcBWhqgbv5kutVy3oejUqIp3RDauYiyS8Dr+qMoW7WtzbGis3
 6SzhxS9EAlxMUXiAcjtuCIEk8HViu59PBK/Masfv0enbpmuXrkl7wDfnceIfNjiZpj
 I4Uen7iPJHbUEpiNIF8MDO/vg7u9LYMHbsg5/E+fhhjygioN3sVfMYD8ZI/IplU8Lj
 Uw7jB+YRDcNc0ogBiZAmK82gw8nQ+WcdZFr7V25zEPKBkmYi9aCDRNp1TOR++JFYeS
 ZGB3sGQvUcqhw==
Message-ID: <sashiko-outbox-263832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v8 1/6] igb: don't wait for RTNL when runtime
 suspending
To: "Antonio Quartulli" <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210153450.1913294-2-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-2-antonio@mandelbit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 15:35:10 +0000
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] igb: igb_rpm_retry_task() can wake an already runtime-suspended
  device
--

commit 406aa84c953495d54b4a13fb785f47c8f335dfdb
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: don't wait for RTNL when runtime suspending

This commit avoids an RTNL deadlock during runtime suspend by switching
__igb_shutdown() to rtnl_trylock() when suspending at runtime, returning
-EBUSY and scheduling igb_rpm_retry_task() to retry when RTNL is held.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 131df3e09ba14..2fb9615d3bab3 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -9665,6 +9679,18 @@ static int igb_runtime_idle(struct device *dev)
>  	return -EBUSY;
>  }
> =20
> +/* Resuming and releasing the device runs igb_runtime_idle(), which sche=
dules
> + * a new suspend if the link is still down
> + */
> +static void igb_rpm_retry_task(struct work_struct *work)
> +{
> +	struct igb_adapter *adapter =3D container_of(work, struct igb_adapter,
> +						   rpm_retry_task);
> +
> +	pm_runtime_get_sync(&adapter->pdev->dev);
> +	pm_runtime_put(&adapter->pdev->dev);
> +}

[Severity: Low]
Can igb_rpm_retry_task() wake an already runtime-suspended device?

__igb_shutdown() queues rpm_retry_task on the CPU-bound system_percpu_wq
via schedule_work(), while pm_wq is WQ_UNBOUND.  If the work item is
delayed past a subsequent runtime suspend on another CPU,
pm_runtime_get_sync() resumes the already-suspended device:

CPU0                              CPU1
__igb_shutdown()
  !rtnl_trylock()
  schedule_work(rpm_retry_task)
  return -EBUSY
                                  rtnl_unlock()
                                  pm_runtime_put()
                                    pm_schedule_suspend(..., 5s)
                                  ...
                                  igb_runtime_suspend() /* RPM_SUSPENDED */
igb_rpm_retry_task()
  pm_runtime_get_sync()  <-- wakes already-suspended device
  pm_runtime_put()

This wakes the device from D3hot back to D0 via igb_runtime_resume() ->
__igb_resume(), re-allocating interrupt vectors and rings and resetting
the hardware, only for pm_runtime_put() to schedule another suspend.

Calling pm_runtime_barrier(&adapter->pdev->dev) followed by
pm_request_idle(&adapter->pdev->dev) would wait for the -EBUSY suspend
to return to RPM_ACTIVE and queue an idle check only if the device is
still active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210153450.1913=
294-1-antonio@mandelbit.com?part=3D1
