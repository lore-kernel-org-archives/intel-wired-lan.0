Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CD9606A689
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 09:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ozEF2F6O;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMiZTEeD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AEEA980AD0;
	Mon, 28 Dec 2026 09:18:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0jUiqHsy8OlD; Mon, 28 Dec 2026 09:18:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 62C6080AD6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798449533;
	b=UOpkPHR539uuVq7MxsSBg3BL2MeFxCCMXFIx2Hfobo8fer/QiGjMcvn4as8EEQvM21U1
	 47Bx40fCwEgiYHIsIwI2zvJQiDy27aek2hBqzBwErBSjsE6avkylp/7uL52hRTOHblUHV
	 qf0ZvkwGAehbi1LmX5HOxIAhommmyqCbibrW1rxylQ28tmleNgd8Njp47PLVOpz+fmiyu
	 zRrODtyGV8cQWPVGMzmzWchcoAxBwdmmGYuQYUbRdx2PEXzFeE64SfYq8J8uPFVhedWsj
	 oTHzauDK3fD0LUpCztGSKkzpEiMMsVq6QgsyEONA2bqZ9DJiq5/KdIcA6dr28Ta2YVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798449533;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=oRh23F6Qx3N18i+Ib2rN9JAYXq8hbjTYhm8busNaJE8=;
	b=I7t8L6ZMs2/JRktspiPw5cx+BV4akAqXps8jLjz08RadIO8pYfgDT46TyW+9z4W49v/K
	 7q0U82BwufSWSwH6zrDrPZZcmpckKPg0S1vbWskPdRE+3zxXTgYcgM0eYojcD+IO0kKRT
	 D04MP1lfvEe3tdrhZufDUN+7fqZQ9y5PKTb1vIeyD6b9IGz/uoNNe7Nmo0+QkSpqA7JBj
	 uh1nvDIzGSFJ7a7yjrUBuXVQ013/FG5ZeLgWeL1GxI1oz4rkgmGqNXPMbteDSeoiAyDeH
	 NUeYaJKAjsbEAlyxfoBEeYsEdOk0jHGR8oPYUD8yqJ4FWnPsqRnWXofPZn6dOzice9w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798449533;
	bh=oRh23F6Qx3N18i+Ib2rN9JAYXq8hbjTYhm8busNaJE8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ozEF2F6Ocg+rWhxgbbizGQ8n2kmR00k5xHlJFIFcrCoAm2C5bZhjK+AV+h+i6rw8u
	 DybK4eK6jaJm3M6gbGeD9dEEvQAjD3prXn4kGeTEjjjmGpXydkbLhU6R6t9m7Cw5JR
	 /wLGfyTXnJpb6QqLLRJSSETqHEJwhxULiCU3D4RWydgBD8A3LA9toqyufNzeDFnvHU
	 VxR3dhM7jq7BmUbOKxXmckjk1ygJ4TVWfnn1LLC+2NXRi7P8R5owbDcuOeE634sSro
	 PDm7aXo5ALDZZXkWXwMPzLdD75OiF2MZKUa49ZhC96kL5OktT263+uXdbpPoC5rFBZ
	 ZhpW3qjr7UyMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 62C6080AD6;
	Mon, 28 Dec 2026 09:18:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E956443
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 09:18:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CECA5400CE
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 09:18:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WVTLzVHqvobe for <intel-wired-lan@lists.osuosl.org>;
 Mon, 28 Dec 2026 09:18:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7B62C4008D
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=JMiZTEeD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7B62C4008D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 09:18:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 810C360145;
 Mon, 28 Dec 2026 09:18:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F77D1F000D9;
 Mon, 28 Dec 2026 09:18:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798449528;
 bh=oRh23F6Qx3N18i+Ib2rN9JAYXq8hbjTYhm8busNaJE8=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=JMiZTEeDYkStB686vYkRNsJdw+83CztzIvwXsa2WdWi+KNf1g8q8/BYm/WtdzxDLi
 tx2zPDZNIjB+tfaBRSs32NI+LiZS2TjB9F8fbEVFBbfeaoqZqchk0fTzp9gMfSuY8M
 HAPDjCvlKOe3ixwwxrPhFtPxUJsuvy7Wy/z/MD9vxzN8pLfkVCFUtbmWwGnC+9yH9y
 s8mlHJIl/j055CXCiaYDQDd/OGqMHfKGoktsTfUQsI/JraC6zWV1TbE0q6JIbnTXUj
 bq4tQGWCBVz7OyHpkSSCZatcOLD2Kvy/QB7igyTy+BgS3XbedO6obBgFKEjZuXs90i
 SIbJGbSxWkVgw==
Subject: Re: [PATCH net v3] e1000e: close interface if reopen fails after
 offline self-test
From: netdev-bot+sashiko@kernel.org
To: zihengw03@163.com
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 09:18:47 +0000
Message-ID: <179844952703.179043.13689451272054271353@kernel.org>
In-Reply-To: <20261224090628.230682-1-zihengw03@163.com>
References: <20261224090628.230682-1-zihengw03@163.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 (4) · Medium: 0 (2) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] After a failed reopen, there is still a window in which netpoll
  can enter the torn-down adapter, and the patch prints a new e_err()…
- [Low] The patch is tagged `Cc: stable@vger.kernel.org` with `Fixes:
  d5ea45da1f04` (2016), so it will be selected for stable trees that do…
- [Low] The kernel-doc for e1000e_close() still says that a global MAC
  reset is issued and all transmit and receive resources are freed.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but the
  err_req_irq unwind in e1000e_open() frees the Rx buffers and both…
- [High] This problem wasn't introduced by this patch, but the same
  unchecked reopen after an offline self-test exists in the sibling…
- [High] This problem wasn't introduced by this patch, but on
  e1000_pch_spt and newer MACs (i219) the err_req_irq unwind in…
- [High] This problem wasn't introduced by this patch, but
  e1000_print_hw_hang() can run after the Tx ring has been freed.
- [High] This problem wasn't introduced by this patch, but the offline
  self-test closes the adapter with a direct e1000e_close() call while…
- [Medium] This problem wasn't introduced by this patch, but
  e1000_diag_test() compares the whole flags field with…
- [Medium] This problem wasn't introduced by this patch, but the
  err_req_irq unwind in e1000e_open() calls e1000e_release_hw_control()…

--

e1000e: close interface if reopen fails after offline self-test

This commit checks the return value of e1000e_open() after the offline
self-test in e1000_diag_test() and calls netif_close() when the reopen fails.
It adds an __E1000_OPEN state bit so that e1000e_close() becomes a no-op on an
adapter that was already unwound. It also clears buffer_info in the ring setup
error paths.

>     Check the return value of e1000e_open() in e1000_diag_test(). On
>     failure, log the error, mark ETH_TEST_FL_FAILED, call netif_close()
>     under the RTNL lock already held by dev_ethtool() (rather than
>     dev_close(), since dev_ethtool() already calls netdev_lock_ops()) so
>     IFF_UP and netif_running() are cleared, and set if_running = false.

[ ... ]

>     Fixes: d5ea45da1f04 ("e1000e: call ndo_stop() instead of dev_close() when running offline selftest")
>     Cc: stable@vger.kernel.org

[Severity: Low]
Could the stable backport note be moved into the permanent commit message?

The new failure path in e1000_diag_test() calls netif_close(), which does not
exist in v6.12 or older, so applying the patch there would fail to build. The
note that dev_close() is the equivalent on those trees is only in the v3
changelog below the --- separator, and is dropped when the patch is applied.

The text that remains says netif_close() was chosen "rather than dev_close()",
which points a backporter away from the right substitution. Would moving the
note above ---, or annotating the Cc: stable line, work here?

> diff --git a/drivers/net/ethernet/intel/e1000e/ethtool.c b/drivers/net/ethernet/intel/e1000e/ethtool.c
> index 6f45a37b17d4c..41b86564b8ca0 100644
> --- a/drivers/net/ethernet/intel/e1000e/ethtool.c
> +++ b/drivers/net/ethernet/intel/e1000e/ethtool.c
> @@ -1854,8 +1854,17 @@ static void e1000_diag_test(struct net_device *netdev,
>  		e1000e_reset(adapter);
>  
>  		clear_bit(__E1000_TESTING, &adapter->state);

[Severity: Medium]
This is a pre-existing issue, but can e1000_diag_test() skip this whole
offline branch when offline tests were requested? The branch is selected by
comparing the entire flags field:

drivers/net/ethernet/intel/e1000e/ethtool.c:e1000_diag_test() {
    ...
	if (eth_test->flags == ETH_TEST_FL_OFFLINE) {
    ...
}

ethtool_self_test() passes the user-supplied flags to ops->self_test() without
masking. A request with ETH_TEST_FL_OFFLINE | ETH_TEST_FL_EXTERNAL_LB would
then take the online branch.

The register, EEPROM, interrupt and loopback tests are skipped in that case,
and data[0] to data[3] are set to 0, which userspace reads as a pass. Should
this test the ETH_TEST_FL_OFFLINE bit instead?

[Severity: High]
This isn't a bug introduced by this patch, but what keeps netpoll out of the
adapter while the offline tests are running?

e1000_diag_test() calls e1000e_close() directly, which bypasses the
netpoll_poll_disable() call in __dev_close_many() and leaves netif_running()
true. The rings are freed and buffer_info is NULL until the reopen.

If netconsole is bound to this interface in MSI-X mode, a kernel message
printed during the tests can take this path:

netpoll_poll_dev()
  e1000_netpoll()
    e1000_intr_msix()
      e1000_intr_msix_tx()
        e1000_clean_tx_irq()
          eop = tx_ring->buffer_info[i].next_to_watch;

e1000_intr_msix_tx() only tests __E1000_DOWN after e1000_clean_tx_irq() has
returned, and e1000_netpoll() does not check the new __E1000_OPEN bit.

Can this dereference the NULL buffer_info, or freed memory if it overlaps the
free in e1000e_close(), even when the self-test and the reopen both succeed?

> -		if (if_running)
> -			e1000e_open(netdev);
> +		if (if_running) {
> +			int err = e1000e_open(netdev);

[Severity: High]
This is a pre-existing issue in other drivers and not something this patch
introduced, but are the same unchecked reopens in e1000, igb and igc going to
be handled separately?

drivers/net/ethernet/intel/e1000/e1000_ethtool.c:e1000_diag_test()
		if (if_running)
			e1000_open(netdev);

drivers/net/ethernet/intel/igb/igb_ethtool.c:igb_diag_test()
		if (if_running)
			igb_open(netdev);

drivers/net/ethernet/intel/igc/igc_ethtool.c:igc_ethtool_diag_test()
		if (if_running)
			igc_open(netdev);

If one of these opens fails on a ring allocation or IRQ request, NAPI stays
disabled and the rings are freed while IFF_UP and netif_running() stay set.

The next ifdown, unregister or offline self-test then calls napi_disable() on
an already disabled instance. The wait in napi_disable_locked() has no
timeout:

	while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {

Would that block forever while holding RTNL? The commit message doesn't
mention these drivers, so could it say whether they were considered?

> +
> +			if (err) {
> +				e_err("Failed to reopen interface after offline test: %d\n",
> +				      err);
> +				eth_test->flags |= ETH_TEST_FL_FAILED;
> +				netif_close(netdev);

[Severity: High]
Can netpoll still enter the torn-down adapter between the e1000e_open() unwind
and this netif_close() call?

In that window netif_running() is still true, netpoll has not been disabled,
and tx_ring->buffer_info is NULL. The new e_err() is printed inside it.

With netconsole bound to this interface and the adapter in MSI-X mode (82574),
its output can reach the ring:

netpoll_poll_dev()
  e1000_netpoll()
    e1000_intr_msix()
      e1000_intr_msix_tx()
        e1000_clean_tx_irq()
          eop = tx_ring->buffer_info[i].next_to_watch;

None of these functions check __E1000_OPEN before touching the ring, so would
this dereference the NULL buffer_info?

Moving the e_err() after netif_close() would only narrow the window. The
allocation failure messages in e1000e_setup_tx_resources() and
e1000e_setup_rx_resources() are printed in the same state, before the lengthy
e1000e_reset() in the unwind.

Should e1000_netpoll() bail out when the adapter is not open, with the close
path synchronizing against netpoll callers already in flight?

> +				if_running = false;
> +			}
> +		}
>  	} else {
>  		/* Online tests */
>  
> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
> index 6f85dab5c55c5..c4955da298303 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c

[ ... ]

> @@ -4734,6 +4736,8 @@ int e1000e_open(struct net_device *netdev)
>  
>  	e1000e_trigger_lsc(adapter);
>  
> +	set_bit(__E1000_OPEN, &adapter->state);
> +
>  	return 0;
>  
>  err_req_irq:

[Severity: Critical]
This is a pre-existing issue, and the changelog already defers it to a
separate patch, but can the NIC write received frames into freed pages during
this unwind?

e1000_configure() has already set E1000_RCTL_EN and posted DMA-mapped Rx
buffers by the time e1000_request_irq() or e1000_test_msi() can fail. The
error path then frees the rings before the MAC is reset:

drivers/net/ethernet/intel/e1000e/netdev.c:e1000e_open() {
    ...
err_req_irq:
	cpu_latency_qos_remove_request(&adapter->pm_qos_req);
	e1000e_release_hw_control(adapter);
	e1000_power_down_phy(adapter);
	e1000e_free_rx_resources(adapter->rx_ring);
err_setup_rx:
	e1000e_free_tx_resources(adapter->tx_ring);
err_setup_tx:
	e1000e_reset(adapter);
    ...
}

Nothing clears E1000_RCTL_EN before the frees. A frame arriving in that window
could be written by DMA into pages already returned to the allocator, and
descriptor write-back could hit the freed coherent ring.

e1000_power_down_phy() doesn't reliably close the window, because the 82571
and ich8lan callbacks skip the power-down when manageability is active or PHY
reset is blocked.

The reopen in e1000_diag_test() goes through this unwind when IRQ setup fails.
Should Rx and Tx be disabled, flushed and waited for as in e1000e_down(), or
the MAC reset, before the rings are freed?

[Severity: High]
This is also a pre-existing issue, but on e1000_pch_spt and newer MACs (i219),
can the same err_req_irq unwind oops before the new error handling in
e1000_diag_test() is reached?

e1000e_free_tx_resources() sets tx_ring->desc to NULL, and e1000e_reset() then
calls e1000_flush_desc_rings(). That function decides whether to flush from
hardware state only:

drivers/net/ethernet/intel/e1000e/netdev.c:e1000_flush_desc_rings() {
    ...
	if (!(hang_state & FLUSH_DESC_REQUIRED) || !tdlen)
		return;
	e1000_flush_tx_ring(adapter);
    ...
}

TDLEN(0) is still non-zero from e1000_configure_tx(). If the hardware reports
FLUSH_DESC_REQUIRED at this point, e1000_flush_tx_ring() writes through the
NULL descriptor pointer:

	tx_desc =  E1000_TX_DESC(*tx_ring, tx_ring->next_to_use);
	tx_desc->buffer_addr = cpu_to_le64(tx_ring->dma);

Even with a valid pointer, bumping TDT would make the MAC fetch from the freed
ring, since TDBA still points to it. The QEMU e1000e model emulates an 82574,
so the runtime testing would not have exercised this path.

Does the flush and reset need to happen before the rings are freed?

[Severity: Medium]
This is a pre-existing issue as well, and the commit message notes the
release, but should the e1000e_release_hw_control() call under err_req_irq be
conditional on FLAG_HAS_AMT?

On non-AMT parts such as 82571 and 82572, DRV_LOAD is set once in
e1000_probe() and is meant to stay set until remove:

	if (!(adapter->flags & FLAG_HAS_AMT))
		e1000e_get_hw_control(adapter);

After an IRQ setup failure in e1000e_open() the bit is cleared. These paths
set it again only when FLAG_HAS_AMT is set:

  - e1000e_reset()
  - a later successful e1000e_open()

The if (!if_running) block now used after a failed reopen in
e1000_diag_test() doesn't restore it on non-AMT parts either.

Does this leave ASF or pass-through firmware believing the driver is gone,
even with the interface back up, until a resume or AER recovery sets the bit?

> @@ -4767,6 +4771,9 @@ int e1000e_close(struct net_device *netdev)
>  	struct pci_dev *pdev = adapter->pdev;
>  	int count = E1000_CHECK_RESET_COUNT;
>  
> +	if (!test_and_clear_bit(__E1000_OPEN, &adapter->state))
> +		return 0;
> +

[Severity: Low]
This isn't a functional problem, but could the kernel-doc for e1000e_close()
be updated for the new early return? It still says:

 * needs to be disabled.  A global MAC reset is issued to stop the
 * hardware, and all transmit and receive resources are freed.

With __E1000_OPEN clear, the function now returns 0 without doing either, and
the failed-reopen path in e1000_diag_test() relies on that when netif_close()
invokes ndo_stop. A sentence in the kernel-doc, or a comment at the check,
would cover the already-closed case.

>  	while (test_bit(__E1000_RESETTING, &adapter->state) && count--)
>  		usleep_range(10000, 11000);
>  

[Severity: High]
This is a pre-existing issue, but can e1000_print_hw_hang() run after
e1000e_close() has freed the Tx ring?

e1000_clean_tx_irq() queues print_hang_task when it detects a possible Tx
hang. e1000e_close() frees the ring without cancelling or flushing that work,
and the only cancel_work_sync() for it is in e1000_remove().

The work reads buffer_info in its initializers, ahead of the __E1000_DOWN
check:

drivers/net/ethernet/intel/e1000e/netdev.c:e1000_print_hw_hang() {
    ...
	unsigned int eop = tx_ring->buffer_info[i].next_to_watch;
    ...
	if (test_bit(__E1000_DOWN, &adapter->state))
		return;
    ...
}

If the work is queued just before an ifdown or the self-test close, would this
dereference a NULL or freed buffer_info?

Moving the check first would not be enough, since close could still free the
ring after the check. Should e1000e_close() also cancel print_hang_task before
freeing the rings?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224090628.230682-1-zihengw03%40163.com
