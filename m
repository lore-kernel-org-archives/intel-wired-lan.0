Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61401606A337
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 11:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zaR2GCOQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1B8wIx9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 33D92409F1;
	Sun, 20 Dec 2026 11:02:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D9iJRCljA_to; Sun, 20 Dec 2026 11:02:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F147240A0F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797764577;
	b=UNdNefHts/7uZo5tXaRm3WTCP6jsaQtXBvPbkgNfz68MuzUByuc9/OY9MpIH8XO3CG6D
	 FeknPZplgSmyHOs1wX7DN8orOcfj0Q3WsL4IxyUw5NhaZ3a3/4cTi80mgmb0oBFHEO7Ti
	 G7QST/ZEz3mS3FN/omgk8Cvzb0nBO+J3ic7vIK/A+36Vf/J4QxnoeYVC9sP1eGiyb321Y
	 LD6J2ObaGde5wswoYjSfOLi/xUmZUtyOz+V23Ny8XE6T5anYCBBdQ7ahiz2FS2APLmpVI
	 p/20aFR2GROuSekW5RKcoMfYjw/GZi8T4dcLz7Oxg00DTRNtxFilF1fwxboGc1Cyu6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797764577;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9vYXmxAs7RS07UNPmdK527cubbBuhkGCkmPcytSlTZM=;
	b=Vjur7KgzmRiz/OMR7GFRHjrUY6j1eLQzsJwT79RER+XFzxdknSH9ESFPVMIn8AYqImlp
	 JKGNdrDnE0tWIIrOD4VjmMPmfRI8hNeXcyCA8tEmnWyJuJNNV7HQdB910ClFdiflL7CC8
	 u6Wqo9aydB0qOT0icNl5HrYFaL9++VwQHNOpqSiu2kB7Kw0WL/wfXW5PSXc42xx0XACsg
	 +Zkgu+BLRNYhZrxcxq9yk9B7PCYvB8qndD2V53aaN+f/8rnoEHHquxTtZ7aZsegYzwpEg
	 ILfybHEwe5BIeSO78t9xUTzRghdbH7+ywVdHgMPovPT7XnGBwgK7+I62TLScFllK2jg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797764577;
	bh=9vYXmxAs7RS07UNPmdK527cubbBuhkGCkmPcytSlTZM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zaR2GCOQtuHhWtk9H37+MRG5HS3b2KjpMzp1PvXMm3hFZBzjX0y+pEqN+e/eGlvJb
	 whjyX9sgx547FEIPfzDBsjvk0IHcgbYynm98zi43q3fwgA5i5WcrAB1SPVeE1ZaeSr
	 cp37xAV7LHxSckSH4244uWRDNEd5KuXVx5toV5TjgvzDheRMrwTNSPPRcigcVQOmrw
	 35RD4p4WjGF3mPUrrU/SM0gvp8vMdSg5yf7gfbKzXH6IMnDgjR8JMWdWl1Gtot9eaI
	 fHxKLDBwssD2b3+pZ2NN4blVSmV7dWjmPf3clEwWcb6xUtqGZJHrX2fHwqPHNojI8y
	 gK33y4R6oRbTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F147240A0F;
	Sun, 20 Dec 2026 11:02:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BEDCF30A
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 11:02:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BBAC860632
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 11:02:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8es2N_R416QV for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 11:02:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 75C0160629
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sashiko@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=a1B8wIx9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 75C0160629
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 11:02:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1FABD600BA;
 Sun, 20 Dec 2026 11:02:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605F11F000D9;
 Sun, 20 Dec 2026 11:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797764571;
 bh=9vYXmxAs7RS07UNPmdK527cubbBuhkGCkmPcytSlTZM=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=a1B8wIx9GGxB3el640uhVu+yNoe4Mg/t4I6rdYp8akoDkghXk6UhJF052Z5Zk+W3X
 5DFbw/WFfoCEVpUNWr1CXK9dsOWIMiM1lqpgmn/3Z9Nqv4nVnQkZUeBCdvVE1nNxBD
 C1wGTQdI5l+EX0T2W9K+SgZT7JqOxJvQ9VnuR3lAdE7rXRyhfItaeMuQq4eQjrCYGL
 VVzZHTTcXDQrjMnbaDcymN9e5GR3Fu1Rfnt0po+N75y4oi9DKUUqzAAx4FW8s6d54x
 LnVIYsh+iZ9bf0ucvMwYV9uk3bNvskTt1GRTHNqvpPjyNAnTSM4k8nydIvW5dNb6YS
 naTGOkBIHF47A==
Subject: Re: [PATCH net v9 2/6] igb: resume the device before changing XDP or
 XSK settings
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
Date: Sun, 20 Dec 2026 11:02:49 +0000
Message-ID: <179776456990.3147.15288317823745213595@kernel.org>
In-Reply-To: <20261216102346.2580138-3-antonio@mandelbit.com>
References: <20261216102346.2580138-3-antonio@mandelbit.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] igb: RTNL deadlock and rpm_lock inversion via
  pci_disable_sriov() on resume
- [Medium] igb_xdp_setup() still skips the XDP frame-size check when the
  device has no rings at all.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the new
  detached-device checks still misread the PCI error recovery state,…

--

igb: resume the device before changing XDP or XSK settings

This commit makes igb_xdp() resume the device for the duration of the
call. It also adds a new rpm_lock mutex that serializes igb_xdp() with
the ring rebuild done by a runtime resume, and makes a system resume
take RTNL before rebuilding the rings. XDP and XSK setup now handle the
failed-resume state, and the frame size checks fall back to the largest
possible Rx buffer for rings that have no resources.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
> index c8123f07eea47..d11bb83ff70ab 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -2895,15 +2905,32 @@ static int igb_xdp_setup(struct net_device *dev, struct netdev_bpf *bpf)
>  	bool running = netif_running(dev);
>  	bool need_reset;
>  
> -	/* verify igb ring attributes are sufficient for XDP */
> -	for (i = 0; i < adapter->num_rx_queues; i++) {
> +	ASSERT_RTNL();
> +	lockdep_assert_held(&adapter->rpm_lock);
> +
> +	/* After a failed resume the device is detached and its rings have no
> +	 * resources, and igb_close() wouldn't close it: only update the
> +	 * software state
> +	 */
> +	if (running && !netif_device_present(dev) &&
> +	    (!adapter->num_rx_queues || !adapter->rx_ring[0]->desc))
> +		running = false;
> +
> +	/* verify igb ring attributes are sufficient for XDP when adding or
> +	 * replacing a program. Rings without resources, e.g. allocated by a
> +	 * resume while the device is down, aren't configured yet: they get
> +	 * large buffers if needed then.
> +	 */
> +	for (i = 0; prog && i < adapter->num_rx_queues; i++) {

[Severity: Medium]
When the device has no rings at all, does this loop skip the frame size
check completely?

If igb_init_interrupt_scheme() fails during resume, the error path in
igb_alloc_q_vectors() sets adapter->num_rx_queues to 0. __igb_resume()
then returns with the device detached while netif_running() is still
true.

The check above treats !adapter->num_rx_queues as a failed resume and
only updates the software state. This loop then runs zero times, so the
program is installed whatever dev->mtu is (for example 9000).

Rings without resources fall back to igb_rx_max_bufsz(), but nothing
bounds the case where there are no rings. igb_change_mtu() has the same
gap, although that path is blocked while the device is detached.

A later resume can succeed, for example on a system suspend/resume. In
that case __igb_open() sets rx_ring->xdp_prog from adapter->xdp_prog,
and igb_set_rx_buffer_len() picks a buffer of at most 3072 bytes. RLPML
still allows mtu + IGB_ETH_PKT_HDR_PAD, so large frames span several
descriptors.

In igb_clean_rx_irq(), skb stays NULL after a DROP/TX/REDIRECT verdict.
The next non-EOP buffer is then run through igb_run_xdp() as if it were
a new packet. On XDP_PASS it is built into its own skb and delivered to
the stack, with its headers taken from the sender's payload.

Should frame_size also be compared against igb_rx_max_bufsz(adapter)
when num_rx_queues is 0?

>  		struct igb_ring *ring = adapter->rx_ring[i];
> +		unsigned int bufsz = ring->desc ? igb_rx_bufsz(ring) :
> +						  igb_rx_max_bufsz(adapter);

[ ... ]

> diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ethernet/intel/igb/igb_xsk.c
> index aa00c36fe63f6..a4c0287753edc 100644
> --- a/drivers/net/ethernet/intel/igb/igb_xsk.c
> +++ b/drivers/net/ethernet/intel/igb/igb_xsk.c

[ ... ]

> @@ -148,7 +152,12 @@ static int igb_xsk_pool_disable(struct igb_adapter *adapter, u16 qid)
>  		return -EINVAL;
>  
>  	rx_ring = adapter->rx_ring[qid];
> -	if_running = netif_running(adapter->netdev) && igb_xdp_is_enabled(adapter);
> +	/* After a failed resume the rings don't exist, or have no resources:
> +	 * skip them
> +	 */
> +	if_running = netif_running(adapter->netdev) &&
> +		     igb_xdp_is_enabled(adapter) &&
> +		     qid < adapter->num_rx_queues && rx_ring->desc;
>  	if (if_running)
>  		igb_txrx_ring_disable(adapter, qid);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. Still,
can the rx_ring->desc check misread the PCI error recovery state? The
commit message says that state isn't changed.

For a non-permanent failure, igb_io_error_detected() does:

    netif_device_detach(netdev);
    ...
    if (netif_running(netdev))
        igb_down(adapter);
    ...
    pci_disable_device(pdev);

igb_down() disables every q_vector NAPI but keeps the descriptor rings.
This state lasts until igb_io_resume(). If igb_io_slot_reset() fails, it
lasts until the device is removed.

In that window, if_running here is true because rx_ring->desc is still
set. Closing a zero-copy AF_XDP socket then goes through:

igb_xdp()
  igb_xsk_pool_setup()
    igb_xsk_pool_disable()
      igb_txrx_ring_disable()
        napi_disable()

The NAPI it reaches was already disabled by igb_down(). Won't
napi_disable_locked() then spin forever while RTNL and rpm_lock are
held?

The detached-device check in igb_xdp_setup() has the same problem,
because it only looks at rx_ring[0]->desc:

	if (running && !netif_device_present(dev) &&
	    (!adapter->num_rx_queues || !adapter->rx_ring[0]->desc))
		running = false;

So running stays true. igb_close() does nothing on a detached device.
igb_open() then allocates new rings over the existing ones, programs the
ring registers of the frozen function, and requests the IRQs again.

The patch fixes this napi_disable() hang and double open for the resume
case. Should these checks also cover a detached device whose NAPIs were
disabled by igb_down()?

[ ... ]

> @@ -9633,9 +9679,19 @@ static int __igb_resume(struct device *dev, bool rpm)
>  	pci_enable_wake(pdev, PCI_D3hot, 0);
>  	pci_enable_wake(pdev, PCI_D3cold, 0);
>  
> +	/* Don't let RTNL holders that use the rings (e.g. XDP and XSK changes)
> +	 * see them being rebuilt. A runtime resume can't take RTNL, as RTNL
> +	 * holders resume the device synchronously: it takes rpm_lock instead.
> +	 */
> +	if (rpm)
> +		mutex_lock(&adapter->rpm_lock);
> +	else
> +		rtnl_lock();
> +
>  	if (igb_init_interrupt_scheme(adapter, true)) {
>  		dev_err(&pdev->dev, "Unable to allocate memory for queues\n");
> -		return -ENOMEM;
> +		err = -ENOMEM;
> +		goto unlock;
>  	}
>  
>  	igb_reset(adapter);

[Severity: High]
Can this deadlock when igb_init_interrupt_scheme() falls back from
MSI-X while SR-IOV VFs are enabled?

Neither __igb_shutdown() nor the suspend paths disable SR-IOV, so
adapter->vf_data is still set when __igb_resume() runs. If
pci_enable_msix_range() fails in igb_set_interrupt_capability(), the
msi_only path tears down the VFs synchronously:

__igb_resume()
  igb_init_interrupt_scheme()
    igb_set_interrupt_capability()
      pci_disable_sriov()
        sriov_disable()
          sriov_del_vfs()
            pci_iov_remove_virtfn()
              pci_stop_and_remove_bus_device()
                igbvf_remove()
                  unregister_netdev()
                    rtnl_lock()

Before this patch, a system resume took RTNL only after
igb_init_interrupt_scheme() and igb_reset(). It now holds RTNL across
that call. With a VF bound to igbvf in the host, unregister_netdev()
then waits on the RTNL that __igb_resume() already holds. The resume
never completes, and every RTNL user on the system hangs with it.

A runtime resume takes rpm_lock here instead, and the same chain then
takes RTNL under it. That is rpm_lock then RTNL, the reverse of the
order documented in igb.h and used by igb_xdp(). Lockdep will flag
that. The commit message also says a failed resume can be retried
without RTNL while igb_xdp() runs. In that case igb_xdp() holds RTNL
and waits for rpm_lock, while the retry holds rpm_lock and waits for
RTNL.

The MSI-X failure may not need a platform allocation failure either.
If I read the retry path right, an earlier resume whose __igb_open()
failed leaves MSI-X enabled on the PF. A retried
igb_init_interrupt_scheme() then gets -EINVAL from
pci_enable_msix_range() and takes the msi_only path.

The ring rebuild itself needs to stay serialized, so moving
igb_init_interrupt_scheme() out of the locked section doesn't look
right. Would it be better to fail the resume instead of disabling
SR-IOV from this path, or to defer the SR-IOV teardown until after
the locks are dropped? Which do you prefer?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216102346.2580138-1-antonio%40mandelbit.com
