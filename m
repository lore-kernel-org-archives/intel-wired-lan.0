Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD65606A320
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 01:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FXl++HO9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7eU+7p8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5BDEE40A89;
	Thu, 17 Dec 2026 01:28:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O8Xh7bHJRGsX; Thu, 17 Dec 2026 01:28:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3A5EA40AC9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797470890;
	b=LXSs0RkuAR0Qu264Hl0pQUrEUrUYslWKmxYnG8w519uB+STTIuWBi6rPqwQRAQ/n3l7C
	 LejGuViBQVSeNBf/Z7rF3Ce0yLehIINxDUuBL2/3ZsTXwl5xsx3rFhv7BPS+uSBO47Fcj
	 j0FAZ1w7u4BsLxAOfkItNaHGpIPjV2ouORYoY3NiSxbYdwB2LZz7/67GS6pkDMG6VRqiU
	 jvmMva02Di8/BNZqKrSapzxSFKW+v8fZ97EgLFgneJanmoXjCdIxz2cToi5VZkg00A6WP
	 fvNVA07G6aHjj1wsnHSbDdzW5d/wozUyVle3bwEmlARVnxUlqMJh3KyTVI+doRm9fuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797470890;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=td5mQ94uV8dQZFxzAnThx+Tlc75Od9a1zaha+8uLXSA=;
	b=eOp7O3d5/Mvz9lATb0lE7lHLLPCsPPXit5RwUrZZZnS+BAod1G2QXzLDzNMmmr3O+hWU
	 wv1Bzr2kisEBgtIhPDD23rZqKo4UFMhksN7SQnqgsr/9B1y8RFjQnzhyNVvaufHqcLamI
	 02Fvr/iKuI7022ksm0PK/VISL6PgVoJMLkPZM9WiYznhNvgg2UGQEOKp1ut5CLYe+tGxE
	 y/vwv0p2dfXgFf3RRUjzGc9N6h6P1rCP+5ZbQh1Nuh/aU4AH4s9MSX+1d06EUHTPPFuPT
	 SOR93mwTmBI9EkOXeYFmEKPc4dGr4fTmeMf6O85h7clhgMBHd5+VRNYxoMO8tL6rmZw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797470890;
	bh=td5mQ94uV8dQZFxzAnThx+Tlc75Od9a1zaha+8uLXSA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FXl++HO94aZpaMV2G+9krG6JkOMC29EV3HJzb73/Z4oiex+rUe4wcPRf67GhS60lr
	 /s9oJ41GLnAGnwLFSCmNpkVkJUs7Zgj+0LFczybtHm6VAI+2u3xNZm0usxQ/AkE4Mk
	 ItmSNPWHNhPn9IYZPG5w2QumVIO9UDFvZil+tZC9SAvT8Es5zU/iqnkQ90BWsYCqC0
	 Le6fKGl9KTbE+Ts8cn5LuR/Yid+7ciTq/zp35zr2xGe3XyQzsA3G0OUiIC5oKH8/y8
	 T4+z9XGsIgQoUztZ8okt3u0nFekJgT5Dr6W6MUTB+l3rw3e9DVck0CznfxgSShWwuv
	 0c4k2qUu7ZSSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3A5EA40AC9;
	Thu, 17 Dec 2026 01:28:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B30B01BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:28:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A51C560665
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:28:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DEj2f94x8eOy for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 01:28:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5987460628
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=F7eU+7p8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5987460628
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 01:28:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1F4664325D;
 Thu, 17 Dec 2026 01:28:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72F801F00936;
 Thu, 17 Dec 2026 01:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797470886;
 bh=td5mQ94uV8dQZFxzAnThx+Tlc75Od9a1zaha+8uLXSA=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=F7eU+7p8d6WVYc/UxRnNmRFu29TRZejd4UWsexk43CiGnrjFJc3xvEnD2Yc7PQs7N
 PsKpwVSHBGHrG8dx3xphbVS12gCUZg1U64gZM0HBurGvrj6qZDb312HoPH/lVPvLle
 34/0WmodM/8ISu8Qs9RF1jfIaTzLGHFPhYCF39IrARGSMss9TwhFJ7oUBdAleletTo
 m+oEuJpr+NS6TApVSNYMh+80qTTjDG4IrowC6Bqv496Io7+lYBQ/PK28KSBVX61ukA
 a0eLZ6Z6XF9JNxxaXTNBKXZxBc8+/d8nkG/V3XmakRkP1JTOLHt+3y6XzDoRO7T8Nq
 NkmEf+TBZtJiA==
Subject: Re: [PATCH net] e1000e: clear buffer_info on ring setup failure and
 guard ring free
From: netdev-bot+sashiko@kernel.org
To: zihengw03@163.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 01:28:05 +0000
Message-ID: <179747088502.3147.12514557710100646658@kernel.org>
In-Reply-To: <20261214132621.227871-1-zihengw03@163.com>
References: <20261214132621.227871-1-zihengw03@163.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix does not stop the crash or hang it describes.
- [Medium] The commit message gets the crash site wrong.
- [Low] e1000e: Fixes tag cites bc7f75fa9788 instead of d5ea45da1f04

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the
  e1000e_open() error path frees the RX DMA memory while the receiver is…

--

e1000e: clear buffer_info on ring setup failure and guard ring free

This commit sets ring->buffer_info to NULL after vfree() in the tx and rx
ring setup error paths. It also makes e1000e_free_tx_resources() and
e1000e_free_rx_resources() skip cleanup when buffer_info or desc is NULL.
The target is a use-after-free and double vfree() after a failed
e1000e_open() in the ethtool offline self-test.

> The ethtool offline self-test calls e1000e_open() without checking its
> return value and later calls e1000e_close(), which invokes
> e1000e_free_tx_resources() and e1000e_free_rx_resources(), causing
> use-after-free accesses and a double vfree() on buffer_info (or NULL
> dereference if guarded without checking buffer_info/desc).

[Severity: Medium]

Is this description of the crash site accurate?

In e1000_diag_test(), the offline test calls e1000e_close() first and
e1000e_open() last. So the later close comes from ifdown, unregister or a
second self-test, not from the self-test itself.

Also, e1000e_close() always calls e1000e_down() before
e1000e_free_tx_resources() and e1000e_free_rx_resources():

- On SMP, e1000e_down() hangs in napi_synchronize().
- On !SMP, the unguarded e1000_clean_tx_ring() and e1000_clean_rx_ring()
  calls in e1000e_down() fault first. That is a use-after-free on the
  dangling tx buffer_info, or a NULL dereference.

The double vfree() in the free helpers does not appear to be reached on
this path.

Could the commit message be updated so it doesn't suggest that the
reported crash is fixed?

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
> index 6f85dab5c55c5..36714aea8f6ba 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c

[ ... ]

> @@ -2463,14 +2465,17 @@ void e1000e_free_tx_resources(struct e1000_ring *tx_ring)
>  	struct e1000_adapter *adapter = tx_ring->adapter;
>  	struct pci_dev *pdev = adapter->pdev;
>  
> -	e1000_clean_tx_ring(tx_ring);
> -
> -	vfree(tx_ring->buffer_info);
> -	tx_ring->buffer_info = NULL;
> +	if (tx_ring->buffer_info) {
> +		e1000_clean_tx_ring(tx_ring);
> +		vfree(tx_ring->buffer_info);
> +		tx_ring->buffer_info = NULL;
> +	}
>  
> -	dma_free_coherent(&pdev->dev, tx_ring->size, tx_ring->desc,
> -			  tx_ring->dma);
> -	tx_ring->desc = NULL;
> +	if (tx_ring->desc) {
> +		dma_free_coherent(&pdev->dev, tx_ring->size, tx_ring->desc,
> +				  tx_ring->dma);
> +		tx_ring->desc = NULL;
> +	}
>  }

[Severity: High]

Does this fix actually stop the crash or hang it describes?

The root cause looks like it is in e1000_diag_test() in ethtool.c, which
ignores the return value of e1000e_open():

		clear_bit(__E1000_TESTING, &adapter->state);
		if (if_running)
			e1000e_open(netdev);

Since these are direct driver calls, IFF_UP and netif_running() stay set.
When e1000e_open() fails, its err_req_irq/err_setup_rx/err_setup_tx unwind
leaves the device in this state:

- Both rings are freed, and with this patch buffer_info and desc are NULL.
- The PM QoS request has been removed.
- No IRQ is held.
- NAPI is still disabled from the e1000e_close() at the start of the
  offline test, because napi_enable() never ran.

The next e1000e_close() can come from ifdown, unregister_netdev on unbind,
or a second offline self-test. It runs e1000e_down() before it reaches the
newly guarded free helpers:

e1000e_close()
  e1000e_down()
    napi_synchronize(&adapter->napi);
    ...
    e1000_clean_tx_ring(adapter->tx_ring);
    e1000_clean_rx_ring(adapter->rx_ring);

With CONFIG_SMP, napi_synchronize() loops on msleep(1) while
NAPI_STATE_SCHED is set. That bit is still set from the earlier
napi_disable(). Wouldn't this hang forever with RTNL held?

On !SMP, e1000_clean_tx_ring() has no NULL checks:

- e1000_put_txbuf() dereferences tx_ring->buffer_info[i].
- It does memset(tx_ring->buffer_info, ...).
- It does memset(tx_ring->desc, ...).

Before the patch this was a use-after-free on the dangling buffer_info.
With the patch it becomes a NULL dereference.

After that point, e1000e_close() also does three things on state the
failed open has already torn down:

- e1000_free_irq() on IRQs that are not held.
- napi_disable() on an already-disabled NAPI, which waits while
  SCHED|NPSVC are set.
- cpu_latency_qos_remove_request() a second time.

Other paths gated on netif_running() reach the same unguarded
e1000e_down()/e1000e_up():

- e1000_set_ringparam()
- e1000_change_mtu()
- e1000e_reinit_locked() and reset_task
- suspend

e1000e_up()->e1000_configure() would program the stale ring DMA bases and
call alloc_rx_buf() through the NULL buffer_info/desc.

Would it be better to handle the e1000e_open() failure in
e1000_diag_test() instead? For example, it could use dev_close() or
otherwise leave the device in a consistent down state, rather than only
making the free helpers NULL tolerant.

> @@ -2485,17 +2490,21 @@ void e1000e_free_rx_resources(struct e1000_ring *rx_ring)
>  	struct pci_dev *pdev = adapter->pdev;
>  	int i;
>  
> -	e1000_clean_rx_ring(rx_ring);
> +	if (rx_ring->buffer_info) {
> +		e1000_clean_rx_ring(rx_ring);
>  
> -	for (i = 0; i < rx_ring->count; i++)
> -		kfree(rx_ring->buffer_info[i].ps_pages);
> +		for (i = 0; i < rx_ring->count; i++)
> +			kfree(rx_ring->buffer_info[i].ps_pages);
>  
> -	vfree(rx_ring->buffer_info);
> -	rx_ring->buffer_info = NULL;
> +		vfree(rx_ring->buffer_info);
> +		rx_ring->buffer_info = NULL;
> +	}
>  
> -	dma_free_coherent(&pdev->dev, rx_ring->size, rx_ring->desc,
> -			  rx_ring->dma);
> -	rx_ring->desc = NULL;
> +	if (rx_ring->desc) {
> +		dma_free_coherent(&pdev->dev, rx_ring->size, rx_ring->desc,
> +				  rx_ring->dma);
> +		rx_ring->desc = NULL;
> +	}
>  }

[Severity: High]

This is a pre-existing issue and was not introduced by this patch. Since
this path is being touched, though: can the e1000e_open() error path free
the RX buffers and descriptor ring while the receiver is still enabled?

Before e1000_request_irq() runs, e1000e_open() has already called
e1000_configure(). That sets E1000_RCTL_EN in e1000_setup_rctl() and
writes it in e1000_configure_rx():

	/* Enable Receives */
	ew32(RCTL, rctl);

It also posts buffers to the hardware via alloc_rx_buf().

If e1000_request_irq() or e1000_test_msi() fails, the unwind is:

err_req_irq:
	cpu_latency_qos_remove_request(&adapter->pm_qos_req);
	e1000e_release_hw_control(adapter);
	e1000_power_down_phy(adapter);
	e1000e_free_rx_resources(adapter->rx_ring);
err_setup_rx:
	e1000e_free_tx_resources(adapter->tx_ring);
err_setup_tx:
	e1000e_reset(adapter);

e1000e_free_rx_resources() unmaps and puts each posted page, then
dma_free_coherent()s the descriptor ring. Nothing clears RCTL.EN or waits
for in-flight DMA until e1000e_reset() runs afterwards.

e1000_power_down_phy() may not power down the PHY when manageability or
WoL is active, so the link can stay up.

Could a frame that arrives in that window be DMAed into freed pages, or
have its descriptor status written into freed coherent memory?

e1000e_down() avoids this by clearing RCTL.EN, flushing and resetting
before it cleans the rings. Would a similar order make sense here?

[Severity: Low]
Does the cited commit actually contain the scenario described in the
changelog?

In bc7f75fa9788, e1000_diag_test() used dev_close() and dev_open()
around the offline test. A failed dev_open() leaves IFF_UP clear, so no
later close would run e1000e_free_tx_resources() or
e1000e_free_rx_resources() on a ring whose setup had failed.

The only other caller of the setup helpers at that point was
e1000_set_ringparam(). It did not free a ring after that ring's setup
failed either.

The direct e1000e_close()/e1000e_open() calls in e1000_diag_test(),
with the e1000e_open() return value ignored, came in with d5ea45da1f04
("e1000e: call ndo_stop() instead of dev_close() when running offline
selftest"). That is the change that makes this path reachable, because
IFF_UP and netif_running() stay set after a failed open.

Should the Fixes tag point at d5ea45da1f04 instead? That would let
stable backports and bisection target the right range.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214132621.227871-1-zihengw03%40163.com
