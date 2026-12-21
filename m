Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB7E606A334
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 16:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FJXEeygX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQj7ckWh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 31E1F80A9F;
	Mon, 21 Dec 2026 16:37:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FeFRLx7hrXUr; Mon, 21 Dec 2026 16:37:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 228E680A7A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797871020;
	b=TK/SdBaFPtbwtpeC6bGC8nPpdMR+yQgGdbVy5ZB+683AZGJM/k6Cgfy98oV9YMvBSraN
	 VMkEyMH3X/FcwakmCetDp/u0R84EWMDH2khcuVw5g65sOiM/x2NtjenBNer0AEgAuDtvz
	 IxwOpM+cAxj5LdJfLMAdlb7R/q1oE4cLQK4Yu5Pw8bxTWHkYyUH941LlqgRV+Nyjw5kZc
	 BolMxln1kReTvZEBoDci8JvS9OHUABZTlYBO+vL/N2v8rSyI208rirsjEYXfUNwU45Nj/
	 K1TW0MzMC2bvBZcqcLchpftzGXutHf4ARFecl4ZUOhJMf3HYjT2+FFGwtUzkQRl4DGA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871020;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BxQyb7yuQeHExIs3cyeCj/ynnRuxYXAZheNOhF4hboA=;
	b=fvMko5Y/bwDKoHrTH/P4+CpUyY7+9tn8Gu5TqoQIYow0KZw5xl5RHcxETeIMukJpoQGD
	 tnCQ5GfTSEw8lEylEzMm/BZwHWAncXMewzc3HX5uNEJpmAm6mTo2ji95E/+Etv6zhEWlw
	 3tK6cQaDfHf+m6BBvlpn3RvePPHrTCO81/HoHFQqbNcXKZXS8P2A+T561sMpUQqFFGA0v
	 Znd8HaEBnWkuEwtJ7Q/elG+nd1agPK5tzptoI/nSTbclb6r3h6NkTxF0V3sg2Ry5jSe20
	 fpKa6NNZ157jric0boz4sNERyiZpquJ8oVUKtiLbWs3fgbJXYQb07wqhgBCsAjrOxyg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQj7ckWh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797871020;
	bh=BxQyb7yuQeHExIs3cyeCj/ynnRuxYXAZheNOhF4hboA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FJXEeygXHYet/1zi8E3DrEb00kt8LVvIC/zpm3fYQ5Deb8S0zSyFdoGhNb6QEmS0a
	 EKiU30/rLVgIKnV6lI0cmDK4IAoKdIZdCPrh1tM6VGIejPhi9dLg9U/pA3Hq2+r9S7
	 OtfHZt7Dp+tqO4GBqduGHmlOkwoW/fv84Vo7/QssXsYo4Q+QadFPcUumGgWgeJhPWR
	 4bFBaHSjgvuSCcjR4k0UNfgKxhJlRanhqShUk+5cTA6ukX3iL5vQYQuLoSz31QE6JO
	 qU3kbhXVm3XAc2mzCmcNq2+ZQC55PcQaiwNLf3AyIrpHWlIdCaMpHfZVeRGJ0ib6da
	 lN/c3rQ2J0tYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 228E680A7A;
	Mon, 21 Dec 2026 16:37:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C546330
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 16:36:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7205D80A79
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 16:36:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id La80dV6H4l5K for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 16:36:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2FB3C80A7A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=OQj7ckWh
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2FB3C80A7A
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 16:36:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2667542ABD;
 Mon, 21 Dec 2026 16:36:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2A091F000D9;
 Mon, 21 Dec 2026 16:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797871016;
 bh=BxQyb7yuQeHExIs3cyeCj/ynnRuxYXAZheNOhF4hboA=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=OQj7ckWhWypp/XUfovP2NRoLKQWOykXzchAT3wwC9mavK9gT5DUz0wOFt+N8Ejk5p
 3FUMrBNt2wTzccnnUq35mIo36fkHuquS+aD4rHsbruKOv+xb7khCghwRkgc0mOMrt+
 mLFMey6CwLuTB5XQ4xXWX9X1aPPlOIHNSiHRWpW4Z2W+F/+yQIyjdtUqsvX3jPVFw6
 jRxtxrdhC33LXlx0Ski01RVn0FZfQ54SoonYXT81jNr4tAjpzXn0k22naBWUj7kxj+
 GVHI5nFwn07CuwVXE2g9fGyx+QUMl6luSvQps833SdOi3ZxM8HqAnm7PcIqdjKpwcu
 x4J2A6re3/HLA==
Subject: Re: [PATCH net v10 1/5] igb: resume the device before changing XDP or
 XSK settings
From: netdev-bot+sashiko@kernel.org
To: antonio@mandelbit.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 janislacis06@gmail.com, jedrzej.jagielski@intel.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, sriram.yagnaraman@ericsson.com, kurt@linutronix.de,
 maciej.fijalkowski@intel.com, hkallweit1@gmail.com, joe@dama.to,
 rafael@kernel.org, sven.auhagen@voleatech.de, netdev@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
 stable@vger.kernel.org
Date: Mon, 21 Dec 2026 16:36:54 +0000
Message-ID: <179787101420.3147.10753687450770386761@kernel.org>
In-Reply-To: <20261217154909.2455384-2-antonio@mandelbit.com>
References: <20261217154909.2455384-2-antonio@mandelbit.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 (2) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new rpm_lock is documented with the lock order "RTNL, then
  rpm_lock", and igb_xdp() takes it that way.
- [Medium] igb_xdp() now calls pm_runtime_get_sync() with RTNL held for
  every XDP_SETUP_PROG and XDP_SETUP_XSK_POOL command.
- [Low] The new comment in igb_xdp() says that after a failed resume "the
  device stays detached, with rings that have no resources".

Pre-existing issues:
- [High] This patch serializes igb_xdp() against a runtime resume with
  pm_runtime_get_sync() and the new rpm_lock.
- [High] igb_xdp_setup() ignores the return value of igb_open().

--

igb: resume the device before changing XDP or XSK settings

This commit makes igb_xdp() runtime resume the device and take a new
rpm_lock mutex. The runtime resume path also holds that mutex while it
rebuilds the rings. The XDP and XSK setup paths now handle the rings left
behind by a failed resume, and the XDP frame size is checked against the
largest buffer that unconfigured rings can get.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index 131df3e09ba14..5aefc605a464a 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -2894,17 +2919,26 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
>  	bool running = netif_running(dev);
>  	bool need_reset;
>  

[ ... ]

> +	/* After a failed resume the device is detached and its rings have no
> +	 * resources, and igb_close() wouldn't close it: only update the
> +	 * software state
> +	 */
> +	if (running && !netif_device_present(dev) &&
> +	    (!adapter->num_rx_queues || !adapter->rx_ring[0]->desc))
> +		running = false;

[Severity: High]
This is a pre-existing issue, but since this hunk reworks the running
shortcut: what happens when igb_open() fails after igb_close() here?

igb_xdp_setup() ignores the return value:

	if (running)
		igb_open(dev);

	return 0;

__igb_open() can fail on a ring allocation -ENOMEM, an igb_request_irq()
error, or netif_set_real_num_*_queues(). Its error path frees the
descriptor rings but leaves __LINK_STATE_START set. The NAPIs also stay
disabled from the earlier igb_down(), and the device is still present.

The next XDP add or remove on this interface, or an ip link set down, then
goes through:

igb_close()->__igb_close()->igb_down()->napi_disable()

on NAPIs that are already disabled. Would napi_disable_locked() then loop
forever with RTNL held? Would igb_free_irq() also free IRQs that were
never requested?

The new running = false shortcut only applies when
!netif_device_present(), so it doesn't cover this state.

Could the igb_open() error be propagated here, or the rings checked, like
the ring->desc checks this patch adds to the XSK paths?

[ ... ]

> @@ -2941,16 +2975,32 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
>  static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
>  {
>  	struct igb_adapter *adapter = netdev_priv(dev);
> +	int err;
> +
> +	/* The rings only exist while the device is resumed, and a runtime
> +	 * resume rebuilds them holding rpm_lock. If resuming fails, the device
> +	 * stays detached, with rings that have no resources: igb_xdp_setup()
> +	 * and igb_xsk_pool_setup() check for that.
> +	 */

[Severity: Low]
This comment says a failed resume leaves the device detached "with rings
that have no resources". Is that the only failed-resume state?

When igb_init_interrupt_scheme() fails, __igb_resume() takes goto unlock
with no rings at all. __igb_shutdown() has already freed the q_vectors,
and igb_alloc_q_vectors() resets num_rx_queues to 0 on failure.

The code does handle both states. igb_xdp_setup() checks
!adapter->num_rx_queues and igb_xsk_pool_disable() checks
qid < adapter->num_rx_queues. The commit message and the
igb_xdp_rx_bufsz() comment also say "the rings don't exist, or have no
resources".

The same applies to the new comment in igb_xsk_pool_enable(). There the
no-rings case is rejected earlier by qid >= adapter->num_rx_queues with
-EINVAL, not by the commented -ENODEV check.

Could both comments cover both cases?

> +	pm_runtime_get_sync(&adapter->pdev->dev);
> +	mutex_lock(&adapter->rpm_lock);

[Severity: Medium]
Can this pm_runtime_get_sync() deadlock against a runtime suspend that is
already in progress?

igb_runtime_suspend()->__igb_shutdown() starts with rtnl_lock(). Suppose
the delayed runtime suspend scheduled after link loss is in RPM_SUSPENDING
and blocked on RTNL. The RTNL holder that enters igb_xdp() then waits in
rpm_resume() for that suspend to finish:

pm_wq
igb_runtime_suspend()
  __igb_shutdown()
    rtnl_lock()            <- waits for the RTNL holder

RTNL holder
igb_xdp()
  pm_runtime_get_sync()
    rpm_resume()           <- waits for RPM_SUSPENDING to end

The commit message says this deadlock already exists for ethtool. Before
this patch, though, igb_xdp() only reached a runtime PM wait through
igb_close()/igb_open(), when a program was added or removed on a running
interface.

Now every XDP_SETUP_PROG and XDP_SETUP_XSK_POOL command waits. That
includes XSK pool teardown on socket close (xp_release_deferred()),
NETDEV_UNREGISTER and program replacement.

The series dropped "igb: don't wait for RTNL when runtime suspending".
Is there a plan to fix this for the callers that now wait?

[ ... ]

> @@ -6706,19 +6757,12 @@ static int igb_change_mtu(struct net_device *netdev, int new_mtu)
>  	struct igb_adapter *adapter = netdev_priv(netdev);
>  	int max_frame = new_mtu + IGB_ETH_PKT_HDR_PAD;
>  

[ ... ]

> +	if (igb_xdp_is_enabled(adapter) &&
> +	    max_frame > igb_xdp_rx_bufsz(adapter)) {
> +		netdev_warn(adapter->netdev,
> +			    "Requested MTU size is not supported with XDP. Max frame size is %d\n",
> +			    max_frame);
> +		return -EINVAL;
>  	}

[Severity: High]
This isn't a bug introduced by this patch, but igb_change_mtu() now calls
igb_xdp_rx_bufsz(). The new rpm_lock comment in igb.h says the lock is
held "by the RTNL holders that use them while the device may be resuming".
Should igb_change_mtu() also resume the device and take rpm_lock?

igb_change_mtu() runs under RTNL only, and the core doesn't resume the
device for ndo_change_mtu. That seems to leave two problem cases.

The first is a race with a runtime resume, which holds rpm_lock but not
RTNL. igb_set_interrupt_capability() publishes num_rx_queues before
igb_alloc_q_vectors() fills rx_ring[]. With XDP enabled, igb_xdp_rx_bufsz()
can then dereference a NULL rx_ring[i]:

	for (i = 0; i < adapter->num_rx_queues; i++) {
		struct igb_ring *ring = adapter->rx_ring[i];

		if (ring->desc)

If the interface is up, igb_down() can also call napi_disable() on a NAPI
that __igb_open() hasn't enabled yet, and that call never returns.

The second is an MTU change while the device is runtime suspended, or
after a failed resume. __igb_shutdown() has freed all q_vectors and rings,
but netif_running() is still true. igb_xdp_rx_bufsz() returns the default
size, so the check passes. Then:

igb_change_mtu()
  igb_down()
    rd32(E1000_RCTL)       <- function in D3, reads all-ones

igb_rd32() then sets hw->hw_addr = NULL, and the port stays dead until the
driver is rebound. After that, igb_up() calls
igb_assign_vector(adapter->q_vector[0], 0) with a NULL q_vector when
IGB_FLAG_HAS_MSIX is clear (MSI or legacy interrupts).

Either case can be hit by running ip link set dev <igb> mtu N in two
situations. One is after the link has been down long enough for runtime
suspend (igb_runtime_idle() schedules it after 5 s). The other is during
a PME-triggered runtime resume.

The later patches in the series don't touch igb_change_mtu().

[ ... ]

> @@ -9618,9 +9662,17 @@ static int __igb_resume(struct device *dev, bool rpm)
>  	pci_enable_wake(pdev, PCI_D3hot, 0);
>  	pci_enable_wake(pdev, PCI_D3cold, 0);
>  
> +	/* Don't let igb_xdp() see the rings being rebuilt. A runtime resume
> +	 * can't take RTNL, as RTNL holders resume the device synchronously:
> +	 * it takes rpm_lock instead.
> +	 */
> +	if (rpm)
> +		mutex_lock(&adapter->rpm_lock);
> +
>  	if (igb_init_interrupt_scheme(adapter, true)) {

[Severity: High]
Does holding rpm_lock across igb_init_interrupt_scheme() break the lock
order documented in igb.h, "RTNL, then rpm_lock"?

When pci_enable_msix_range() fails, igb_set_interrupt_capability() falls
back to MSI. With VFs allocated, it then does:

	if (adapter->vf_data) {
		struct e1000_hw *hw = &adapter->hw;
		/* disable iov and allow time for transactions to clear */
		pci_disable_sriov(adapter->pdev);
		msleep(500);

pci_disable_sriov() removes the VFs. A VF bound to igbvf in the host goes
through igbvf_remove()->unregister_netdev()->rtnl_lock(). That takes
rpm_lock before RTNL here, while igb_xdp() takes RTNL before rpm_lock.

The MSI-X failure can come from vector or memory exhaustion. It can also
come from a retried resume after a failed __igb_open() left MSI-X enabled.

The commit message justifies rpm_lock with a failed resume that is retried
on pm_wq while igb_xdp() runs. In that case:

pm_wq
__igb_resume(rpm=true)
  mutex_lock(&adapter->rpm_lock)
  igb_init_interrupt_scheme()
    pci_disable_sriov()
      ... rtnl_lock()      <- waits for the igb_xdp() caller

RTNL holder
igb_xdp()
  mutex_lock(&adapter->rpm_lock)   <- waits for pm_wq

Can this deadlock?

The v10 notes say RTNL was moved out of the system resume rebuild because
it "could deadlock through pci_disable_sriov()". The runtime resume now
holds a lock that is ordered after RTNL across that same call.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217154909.2455384-1-antonio%40mandelbit.com
