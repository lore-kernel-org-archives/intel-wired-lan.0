Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E13606A33E
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 08:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wQtI3PK8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c2lyKwJu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CB964409EF;
	Thu,  3 Dec 2026 08:01:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4v_Kw5KjIcxb; Thu,  3 Dec 2026 08:01:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D83A7409F7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796284918;
	b=T8G935qXCZEFWMccGBYUKmVG71Jh3hWG073+oxNz+XpKhWrTZn3g1xqYikuaE8GQhl9M
	 JQQfxtBteyzK2Iz7BBfUL+cZQ5QhIiNuWs/01fKMzJCvO7RnRfp7m7eXYqgTz4ww+eMBH
	 fx3C16rNu8wl5yKkIm4xzN3tUNKlUI9R1ekS/G7Z2H1kL5r5/At36b55EbvDsV4DpwTBq
	 8ycKOWzJvrpyzTOpeR/YDcZ5/2cz+/iXKqv1MVJALchxKEHMQ3SANON1XgGiuZu2ElTQ5
	 cu/ojp5aP++g2SHdN6+oNUPjQV1a5gDMfXppPfVj08K1bk04JTDEc2Inlp41UrDmZxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796284918;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vBi8/Mx0xtlD5bQ1hSif6l6um898TQw0v4TSrtyV5+A=;
	b=qDCRlO2nTNOTaVAiT5SXY5ppEjdCjul47Di7VvY70ZBH5uI3itUEF+E3qEakYdFU4wtr
	 wyH6Tw8uxM6rwc9nn+nYFvL4P2rH7GNzCAA62K4j4Fc5kf5YUm8s4DRhDlJpu2xi6T1rd
	 AbW8DdU21KizBzbVmudr3+bdJQQg8NMx7U54OyxOOFIZWNH1vCzPVoVLrNQVRQBSngbgY
	 glRVuprpPRsWsV1bKnO+dBsXrCXqPOU9DTVaWQJP+Dxt+ef9p5a2VCfKjeC/SvESq/2le
	 quZslzqRVL57Kvg9X0Sa2XciAum4RMfFqCigR/cpAHVF4pQA6NKTzzp9P3xhJOfM+Zg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796284918;
	bh=vBi8/Mx0xtlD5bQ1hSif6l6um898TQw0v4TSrtyV5+A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wQtI3PK8wYiLOqXHRoaDAeKSdJyfR2xhb7/nw16STv6nxUB+0Mj8NH906SgW5E7M+
	 cxaof3hF/p5Xtlq+KRb2Y1sAKrLEeFLc7wA8J4+0NoraeFIZNe/lODCb43tok26vCd
	 D9UDToKgMbDPOgsod7diWNdHze+B3nz0rRvceySE62XDzqtZDuxwyAcXpUMZuFqCWG
	 BoC3D3XN/HeyTWjLqdV4QfHPe7jfQbX/36dnVDJ5gjLdHncMbu0X7Rr9vAClVHJuKO
	 BjgfB65MJfePNIZBrG7s0aaAqhNvd7MhoQNilGLzoLqMJK5NBt9yngEjwxMSfOauXs
	 kqs2dEdD58jlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D83A7409F7;
	Thu,  3 Dec 2026 08:01:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F8BC33E
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 08:01:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 916046141E
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 08:01:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O00nui77b7Ux for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 08:01:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5EBE5610D8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=c2lyKwJu
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5EBE5610D8
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 08:01:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9106B40E2E;
 Thu,  3 Dec 2026 08:01:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BEF41F00893;
 Thu,  3 Dec 2026 08:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796284915;
 bh=vBi8/Mx0xtlD5bQ1hSif6l6um898TQw0v4TSrtyV5+A=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=c2lyKwJukTOHLliy6cbufOB9zNTm+K60oEoA8xhTqs0FNA/IBj8jjp1bVpT0/lnNz
 VH7HPSySxZNeiFPtCg+wZExgKtFc7N3v0TnqF18aYxx9FLkJrIAQvrIXKgo/tz+i8D
 IDgLN/ZFrNKHl9msptHUG7IFRwD+j0UMdFfUeY0gUrOmSlMeCCeE2DQMTopVnfY+ri
 Ede+S0wpQmG+09gnILdHVHj1WTdoBCBwoLDItAxsVMO97Ap5KqH4jsg9BhR0pVBS5A
 T/txqf/wnmVSsjmGQUKGutW20GXgRovK0PYaSFPo/tT+9BT/5r/gPgJAv9khnIx0/t
 8AFdtvyaZCr5A==
Subject: Re: [PATCH net v7 1/4] ice: stop the service task before the PF is
 unloaded
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 aleksandr.loktionov@intel.com, horms@kernel.org,
 michal.swiatkowski@linux.intel.com, grzegorz.nitka@intel.com,
 pmenzel@molgen.mpg.de, wojciech.drewek@intel.com,
 marcin.szycik@linux.intel.com, martyna.szapar-mudlaw@linux.intel.com,
 ivecera@redhat.com, alice.michael@intel.com, jacob.e.keller@intel.com,
 jbrandeb@kernel.org, patryk.holda@intel.com, sx.rinitha@intel.com,
 aaron.ma@canonical.com, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Date: Thu, 03 Dec 2026 08:01:53 +0000
Message-ID: <179628491355.3146.6554967854382312283@kernel.org>
In-Reply-To: <20261202071642.2527605-2-poros@redhat.com>
References: <20261202071642.2527605-2-poros@redhat.com>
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

- [Low] The patch fixes a second, older bug in the recovery mode branch
  of ice_remove() (drivers/net/ethernet/intel/ice/ice_main.c), but the…
- [Low] ice: clear_bit(ICE_SERVICE_SCHED) before disable_work_sync() in
  shutdown

--

ice: stop the service task before the PF is unloaded

This patch moves the service task stop and the AdminQ waiter cancel in
ice_remove() back to right after ice_free_vfs(). It adds
ice_service_task_shutdown(), which also calls disable_work_sync() and
timer_shutdown_sync() so nothing can re-arm the work or the timer. The
recovery mode branch of ice_remove() now uses the same final stop.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index 47c6798c97e8f..b05eda1bf50ae 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -5375,7 +5391,7 @@ static void ice_remove(struct pci_dev *pdev)
>  	}
>  
>  	if (ice_is_recovery_mode(&pf->hw)) {
> -		ice_service_task_stop(pf);
> +		ice_service_task_shutdown(pf);
>  		scoped_guard(devl, priv_to_devlink(pf)) {
>  			ice_deinit_devlink(pf);
>  		}

[Severity: Low]
This change looks right, but it seems to fix a second, older bug that
the Fixes tag doesn't cover. Should this also carry a Fixes tag for
1de25c6b984d ("ice: support FW Recovery Mode")?

The recovery mode branch of ice_remove() comes from 1de25c6b984d, and
8a37f9e2ff40 never changed it. Before this patch the branch called
ice_service_task_stop() once and returned. That function runs
timer_delete_sync() first and cancel_work_sync() second.

If ice_service_task_recovery_mode() is running at that moment, it
re-arms the timer unconditionally after the delete:

ice_service_task_recovery_mode() {
    ...
	ice_service_task_complete(pf);

	mod_timer(&pf->serv_tmr, jiffies + msecs_to_jiffies(100));
}

cancel_work_sync() only waits for that run to finish. After that,
ice_service_timer() keeps re-arming itself no matter what
ICE_SERVICE_DIS says:

ice_service_timer() {
    ...
	mod_timer(&pf->serv_tmr, round_jiffies(pf->serv_tmr_period + jiffies));
	ice_service_task_schedule(pf);
}

So the timer can still fire after the PF has been freed and the module
has been unloaded.

The commit message only says "The recovery mode branch of ice_remove()
gets the same final stop". Trees that have 1de25c6b984d but not
8a37f9e2ff40 would not see that this fix applies to them. Could the
message also say that this path is fixed, and add the extra tag?

Fixes: 1de25c6b984d ("ice: support FW Recovery Mode")

[ ... ]

> @@ -1707,6 +1707,22 @@ static int ice_service_task_stop(struct ice_pf *pf)
>  	return ret;
>  }
>  
> +/**
> + * ice_service_task_shutdown - stop the service task for PF removal
> + * @pf: board private structure
> + *
> + * A caller that passed the ICE_SERVICE_DIS test before the stop can
> + * still queue the work after it, and a run in progress can arm the
> + * timer after its delete. The PF is going away, so make both
> + * permanently dead, nothing restarts them.
> + */
> +static void ice_service_task_shutdown(struct ice_pf *pf)
> +{
> +	ice_service_task_stop(pf);
> +	disable_work_sync(&pf->serv_task);
> +	timer_shutdown_sync(&pf->serv_tmr);
> +}
> +
>  /**
>   * ice_service_task_restart - restart service task and schedule works
>   * @pf: board private structure

[Severity: Low]
ice_service_task_shutdown() starts with ice_service_task_stop(), and
that clears ICE_SERVICE_SCHED right after cancel_work_sync(), before
disable_work_sync() has run. That leaves the window this helper is
meant to close still open for the SCHED bit.

ice_service_task_schedule() tests the bits and queues the work in
separate steps:

	if (!test_bit(ICE_SERVICE_DIS, pf->state) &&
	    !test_and_set_bit(ICE_SERVICE_SCHED, pf->state) &&
	    !test_bit(ICE_NEEDS_RESTART, pf->state))
		queue_work(ice_wq, &pf->serv_task);

So this interleaving looks possible:

  1. CPU0 in ice_service_task_schedule() passes the ICE_SERVICE_DIS
     test and sets ICE_SERVICE_SCHED.
  2. CPU1 in ice_remove() runs ice_service_task_stop(), which sets
     ICE_SERVICE_DIS, finds nothing queued in cancel_work_sync() and
     clears ICE_SERVICE_SCHED.
  3. CPU0 calls queue_work(), so pf->serv_task is now pending while
     ICE_SERVICE_SCHED is clear.
  4. A worker starts running it before CPU1 reaches
     disable_work_sync(), which then waits for that run to finish.

ice_service_task() and ice_service_task_recovery_mode() both finish
through ice_service_task_complete(), which then hits:

	WARN_ON(!test_bit(ICE_SERVICE_SCHED, pf->state));

If CPU0 instead does its test_and_set_bit() after the clear, the work
is cancelled by disable_work_sync() and ICE_SERVICE_SCHED is left set
on a PF that is going away.

Neither case is a use-after-free, since disable_work_sync() still
drains the run before the VSIs are freed, but rmmod can splat a
warning. Would it be cleaner to open code the final stop so the bit
is cleared last: set ICE_SERVICE_DIS, timer_shutdown_sync(),
disable_work_sync(), and only then clear_bit(ICE_SERVICE_SCHED)? Once
the timer is shut down, a run that calls mod_timer() on its way out
is a no-op, and once the work is disabled nothing can queue it again.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202071642.2527605-1-poros%40redhat.com
