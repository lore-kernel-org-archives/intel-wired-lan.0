Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5732C606A332
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 11:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CCtKCbHc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Evm5tGyY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 336CD60629;
	Sun, 20 Dec 2026 11:02:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rKHfn9WXlcRq; Sun, 20 Dec 2026 11:02:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 268C060638
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797764578;
	b=W5szwl8Vqcv2WPTOs8+Zes/smZOS2/KR2ohqVn9PKGhJQa+e8JogY3vfiWolD+wIyPya
	 zyVDX4fUBrYpoDX5OBZH5VQz+xsbRi4SKRz6Ea7b29d5IfMzPhvKzr0WAcixz9gbCZ0ga
	 9BAOs/NxZye18jKh/4UnhojYOR3VSHYTWui0Vq8Nx0qW1nFoEUDdOt6HbFZR+asGKUAwp
	 CORv4Snx4Fiqtz+IuvSx5VWY4wpheftnjIIM6JzKv12FNJULxisL4jdMIWB4480qwlMLu
	 S/aWPWAWePI6J2M4d/URODkyKfHLGcivijt42scel4ImW8JeHa1XNvHjgBfdTuFlyFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797764578;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5tzBz55L353hiDR5O48qYU+wpGjRSFYU2hbe8HlK1Lk=;
	b=ri+666kTL+9ayRRarycVPF/MQPP2C5V5bqqnnbbLHf1MV0yDlGirwPj8CctnXiQog/wO
	 07NuUyI9rN+L4XZJmeYPOFWk0CvxQLLdaQpehtgYw868Wv0nKmpsPpkgnngtECX6s911q
	 /68CBOOWpyXjwA+TtaPcNFYw6iGBJVPwzKEr4h5WuGHWt5vo4znxn6fHZJ3ZHNHhbwa/4
	 buCNCs1Z8HR0JbnraHLnTyTsHoN1kuAJotUq0Vqf8L0HQEWwkt9bSrkNzrLdq9KH4sOky
	 IzjbbFRALsbQdb6LtHiQdD23Sbi0fbFHSRsZnkcMg6/dZvU2CdyylnR3iEX3tTLDxBQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797764578;
	bh=5tzBz55L353hiDR5O48qYU+wpGjRSFYU2hbe8HlK1Lk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CCtKCbHcEe/BAYVe5a8wtjbxRwOUF3Fqbf5esSWXfD3FVUJqFcT0jtTZHrM5PARuv
	 Li1Gqbbl4ZkDeFKwwV3TMMXZ3/bL4dkmLIknZejDrDljYe8VKyha2yZbU/KOjtpt99
	 w+hCpme2lnhCyNu+bC3u8FElVe+TOzsGrrupf3qJfviho9MfbG89XJr0h08uokbtQ3
	 h0R+xx7ZyUirals/BTCtBouOvrOBi1gq2AiCGCe6ldko6BFiEOLxTUiRRO8/vuwJC3
	 g9MaSU/eT/x8h+lxVacXMSZydV4v7bXdWkfy+V1r6a8IqghALJhJZ4UWxmPKCsHVGv
	 S5F8XtCSHf/0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 268C060638;
	Sun, 20 Dec 2026 11:02:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 695FA9DF
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 11:02:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4F60680EAD
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 11:02:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iyhXa8OD582K for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 11:02:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1F55080883
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Evm5tGyY
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1F55080883
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 11:02:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3638C60CE2;
 Sun, 20 Dec 2026 11:02:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 708801F000DC;
 Sun, 20 Dec 2026 11:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797764573;
 bh=5tzBz55L353hiDR5O48qYU+wpGjRSFYU2hbe8HlK1Lk=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=Evm5tGyY29EUbcTMr3bh7hdi3YV9tD73Xyg01OJrf79rqepP2jdkAzR9a3ZdxGQvq
 EfWlRrStlsyyw//lSCI7nsWiofIc7Tgujvzjx8X5rjRTul+eickdvRhmcRQj6xoSH8
 TEzCydIwNIyhZO6VtH0YWQvGwoi4qZ5fcyt2ICodawYTeQIKfRXWFhg7pkreO4ksPR
 nTIufx4ffUnwKdHwZa0Cej2Jg44bsHK4TsOKxuuoRNmQZWraHcrgmksxvj9kUJ7sza
 7FofAbtDfVR0pWAEE1Tqo3FvLPAz3605Qw0VOW/O0cqR6cbU9N6QB4bPpWEE9ZswqJ
 B2wkyFBCh5rEg==
Subject: Re: [PATCH net v9 4/6] igb: fix RTNL assertions when resuming from
 runtime suspend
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
Date: Sun, 20 Dec 2026 11:02:52 +0000
Message-ID: <179776457200.3147.5237483525725191840@kernel.org>
In-Reply-To: <20261216102346.2580138-5-antonio@mandelbit.com>
References: <20261216102346.2580138-5-antonio@mandelbit.com>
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

- [Low] In the commit message body of "igb: fix RTNL assertions when
  resuming from runtime suspend", the patch does not say that it depends…
- [Low] The new comment above igb_rtnl_resume_task() in
  drivers/net/ethernet/intel/igb/igb_main.c names the wrong guards.

--

igb: fix RTNL assertions when resuming from runtime suspend

On runtime resume, which runs without RTNL, __igb_open() no longer sets
the real queue counts or links queues to NAPIs. A new
igb_rtnl_resume_task() work item takes RTNL and does that work instead.
Until the work item runs, igb_xmit_frame() drops packets for stack queues
the device no longer has, and the RTNL assertion for the RSS key moves
from igb_write_rss_key() to igb_set_rxfh().

Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=13562

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index d11bb83ff70ab..7b93c0d53c381 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -4169,10 +4172,45 @@ static int igb_sw_init(struct igb_adapter *adapter)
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
> + * suspend: apply them from here instead, if the device is still up. Once
> + * it's resumed, no resume or suspend can run until pm_runtime_put(). There
> + * are no q_vectors after a failed resume, or a system suspend or shutdown
> + * that started after the runtime resume.
> + */

[Severity: Low]
Is this comment accurate about what guards the work item?

The usage reference taken by pm_runtime_get_sync() only blocks runtime
suspend. A system suspend through igb_suspend()->__igb_shutdown() with
runtime == false can still run, and so can __igb_resume() with
rpm == false. Both take rtnl_lock(), and that is what keeps them out of
this work item:

__igb_shutdown() {
	...
	if (!runtime) {
		rtnl_lock();
	...
}

The next sentence of the same comment also says a system suspend can
start after the runtime resume.

The part about "no q_vectors after a failed resume" only holds when
igb_init_interrupt_scheme() fails. __igb_open() can also fail during
resume, in igb_setup_all_tx_resources(), igb_setup_all_rx_resources() or
igb_request_irq() on the MSI or legacy path. Its error labels free the
IRQs and rings but never call igb_clear_interrupt_scheme():

err_set_queues:
	igb_free_irq(adapter);
err_req_irq:
	igb_release_hw_control(adapter);
	igb_power_down_link(adapter);
	igb_free_all_rx_resources(adapter);
err_setup_rx:
	igb_free_all_tx_resources(adapter);
err_setup_tx:
	igb_reset(adapter);

__igb_resume() doesn't clear them either, so adapter->num_q_vectors
stays non-zero.

After a failed runtime resume, the num_q_vectors check isn't what
protects the work item. pm_runtime_get_sync() returns -EINVAL because
power.runtime_error is set.

A failed system resume doesn't set runtime_error, and the runtime status
stays RPM_ACTIVE. Suppose a work item queued by an earlier runtime
resume is still pending at that point. It would see pm_runtime_get_sync()
return 1, netif_running() true and num_q_vectors != 0. Could it then
call netif_set_real_num_queues() on a detached device and link the stack
queues to NAPIs that were never enabled?

Could the comment name RTNL and the return value of
pm_runtime_get_sync() as the actual guards?

> +static void igb_rtnl_resume_task(struct work_struct *work)
> +{
> +	struct igb_adapter *adapter = container_of(work, struct igb_adapter,
> +						   rtnl_resume_task);
> +	struct device *dev = &adapter->pdev->dev;
> +
> +	rtnl_lock();
> +	if (pm_runtime_get_sync(dev) >= 0 && netif_running(adapter->netdev) &&
> +	    adapter->num_q_vectors) {

[Severity: Low]
This work item takes RTNL and then resumes the device synchronously.
That is only deadlock-free if the runtime suspend path never waits for
RTNL. That guarantee comes from the earlier patch "igb: don't wait for
RTNL when runtime suspending":

__igb_shutdown() {
	...
	if (!runtime) {
		rtnl_lock();
	} else if (!rtnl_trylock()) {
		schedule_work(&adapter->rpm_retry_task);
		return -EBUSY;
	}
	...
}

Without that patch, __igb_shutdown() calls rtnl_lock() unconditionally,
including on runtime suspend. If a runtime suspend is in RPM_SUSPENDING,
rpm_resume() here waits uninterruptibly for it to finish. Meanwhile the
suspend waits for the RTNL this work item holds.

Should the commit message body state the dependency on "igb: don't wait
for RTNL when runtime suspending" and on "igb: resume the device before
changing XDP or XSK settings"? The only mention is the "patch 1" remark
in the notes below the --- line, and those notes are dropped on apply.

The patch has Cc: stable, its Fixes: tags differ from those of the
prerequisites, and there is no "# depends on" note. The other patches
in the series that have prerequisites name them in their bodies.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216102346.2580138-1-antonio%40mandelbit.com
