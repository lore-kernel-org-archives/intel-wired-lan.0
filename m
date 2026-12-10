Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4659E606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 09:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=NGOVGp0W;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSMFws7i
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 23234807A8;
	Thu, 10 Dec 2026 09:08:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YvO7sHhCf83q; Thu, 10 Dec 2026 09:08:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 276C080D52
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796893714;
	b=WgCuHzZyC74NNVW5ggQThuejmkJZY7sT37yj+7IljLP9/tfh0F2stX/V0jGdtg+lrC96
	 lXFs6F9oqrV2iZpb7z+H0wu4nmeTe6s7vNiVWlbxtbbxOUsJEpbSFBhWDDaonaV+TvEZN
	 kxl/fzpCvPb9zt8x6QBcqMVz7g615f1CEEa2mjMN22Yj9/H7m8Z2jvnzG0ETtXK/iDbXx
	 eSYJe/HEY24L80ysrJ1vpqRHgByfvDWG6eqxd0L9wBba6Tuk8VW5HyNLXjSHF+WOmNoc0
	 PpGoKJCJ/iB48fRXbU1oqrVzNxAZzWXi1ntDLMl0i9nAAqdSrqdDRfpT4CyXmuqRcng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796893714;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=QdflJplWx3a5+rM7/UPHgyXSdlJ+fyOtLKUK5LodmG4=;
	b=pmSoTcqfB9UK0IyjOTArtvWx5ShtECnShxK4wfhxvomJOWNEpfLVLyexHLbpMqtp/e1B
	 AH2cls93EkT5LTN/QXmHHhbYdGoFyj0TjgUssZLVnckkVq0eb5N1JZZPgLUQb+909DuLn
	 gqNanmk9/4M8IRq8hvxoKGhARQAjQPsXhlqIK5fYrJknsXAzD1kUhW1ttTSDcr0WgTF/j
	 xJ4P7wBK9aMiRxPCBzXkYpk2elTEUFN6sZkQSMd9+fcQuzIuHTGJbbVZ7LG83OeL3BdPL
	 0l99DYHxhN84Y0w5ti/JMqk95EPtUhVwQeh1LjaYRNKMFXFkaKKpKuo419YkQWH3kjQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSMFws7i;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796893714;
	bh=QdflJplWx3a5+rM7/UPHgyXSdlJ+fyOtLKUK5LodmG4=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=NGOVGp0WUbK5t5vl3HtE0EVYuEKVPOHR2KwGjjWsHwWzCSoJ0TIuXZXGFViFRMgyy
	 Y+mUwhe9jdkgRpb5qW0TrKIklaU9j5FOIeR2nTQ4OArna3AWgeuQ1lCJHTw8KXWb5W
	 llXAKtZlw7qaF3z6Xjc+irSBewGX/NkltxcHuq7KEhqLqqEja5ohG1R7bCXG4cBXvv
	 QKLlyD0+8fkwfE/5uEo5oiTiukbVwBA4ZPef2oMcKLZ+67WNy+MCcLgnT1jgMEGzXA
	 2QzsIMF5hsA9lD+xcynEyzzVU+eMzMGkm6pfxP5qtc0hY4/oEId/Gfo8KxjLJ52oP/
	 bFH/V1DhH3+TA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 276C080D52;
	Thu, 10 Dec 2026 09:08:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 436A3111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 09:08:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CB90780D52
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 09:08:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xfWwSFCHS66L for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 09:08:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A3A8580D13
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=oSMFws7i
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A3A8580D13
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 09:08:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E891D6138A;
 Thu, 10 Dec 2026 09:08:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BE9E1F0092B;
 Thu, 10 Dec 2026 09:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796893707;
 bh=QdflJplWx3a5+rM7/UPHgyXSdlJ+fyOtLKUK5LodmG4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oSMFws7iTnQXwtX0UUsm9KLY+GM/dfBTVogk8gQbMCfycKSCTjKzfWXe1LUNwM3QW
 2PJiJWTJLDHV7aSbq9unq2zbnE/3+NVvjMzjEs27eyPe/L2zhHd8ag/jrSgTDOON01
 izp4tQyCHdG8eIhnhxcJBHfmEIspPUPpwnj1dKUqAPRejgqmRhHN7e3ac/Xsgv14D7
 mHFFXFbAJ5Ik8HhkkvXb/iPJFjNoQKIbNUHZhwpNI+LNPnJQ0pC74vYy/W+dPBbzh3
 JpUOmcqV2Nsm6eHZyymEZFw/h/QD3spb6DrG+W+WGe/N1msy79loRR8BYTx5/mHaho
 JNt5ybcmdezBw==
Message-ID: <sashiko-outbox-260620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net] i40e: hold RTNL lock and detach netdev in
 i40e_shutdown()
To: Reat <reat.xyz@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261209090803.13115-1-reat.xyz@gmail.com>
References: <20261209090803.13115-1-reat.xyz@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 09:08:26 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] i40e: dev_close() in i40e_shutdown() triggers invalid
  free_irq() and OOB MMIO
- [Medium] i40e: double free_irq() in i40e_shutdown() via unconditional
  dev_close()
- [Medium] i40e: dev_close() in i40e_shutdown() double-frees IRQ on
  quiesced VSI
- [Low] i40e: Fixes trailer and commit log misattribute bug to
  dfc4ff644674
--

commit 5fadffb9dc6c9cf019796d6c89950e789aca5864
Author: Wei Liu <liuwei_sj@live.com>

> i40e: hold RTNL lock and detach netdev in i40e_shutdown()
>
> Commit dfc4ff644674 ("i40e: don't hold RTNL lock for the entire reset")
> removed rtnl_lock() around i40e_prep_for_reset() in i40e_shutdown().
> Although commit 5cba17b14182 ("i40e: hold the rtnl lock on clearing
> interrupt scheme") later added rtnl_lock() around
> i40e_clear_interrupt_scheme(), i40e_prep_for_reset() remained unprotected.
>
> During a forced reboot (e.g. "reboot -f"), userspace daemons such as
> netplugd or concurrent "ip link set down" commands can still invoke
> ndo_stop (i40e_close()) while i40e_shutdown() calls i40e_prep_for_reset()
> -> i40e_pf_quiesce_all_vsi() -> i40e_quiesce_vsi() -> i40e_close().
>
> Because i40e_vsi_close() only guards i40e_down() with
> test_and_set_bit(__I40E_VSI_DOWN, vsi->state) and then unconditionally
> proceeds to i40e_vsi_free_rx_resources(), both threads can concurrently
> clean and free the same rx_ring->rx_bi:
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000020
>   RIP: 0010:i40e_clean_rx_ring+0x6e/0x160 [i40e]
>   Call Trace:
>    i40e_free_rx_resources+0x12/0x80 [i40e]
>    i40e_vsi_free_rx_resources+0x35/0x60 [i40e]
>    i40e_vsi_close+0x4f/0x90 [i40e]
>    i40e_close+0x15/0x20 [i40e]
>    __dev_close_many+0xa2/0x120
>    dev_change_flags+0x26/0x70
>
> Or in the reverse race order, the reboot thread itself hits a double DMA
> unmap warning in iommu_dma_unmap_page() followed by a NULL pointer
> dereference in __page_frag_cache_drain() from i40e_clean_rx_ring(),
> leaving the system hung during shutdown:
>
>   RIP: 0010:__page_frag_cache_drain+0x5/0x50
>   Call Trace:
>    i40e_clean_rx_ring+0xc8/0x160 [i40e]
>    i40e_down+0x1be/0x1f0 [i40e]
>    i40e_vsi_close+0x88/0x90 [i40e]
>    i40e_close+0x15/0x20 [i40e]
>    i40e_quiesce_vsi+0x34/0x50 [i40e]
>    i40e_pf_quiesce_all_vsi+0x39/0x60 [i40e]
>    i40e_prep_for_reset+0x57/0x150 [i40e]
>    i40e_shutdown+0x9c/0x180 [i40e]
>
> Fix this by acquiring rtnl_lock() before detaching and closing all
> associated netdevs and calling i40e_prep_for_reset(), holding it through
> i40e_clear_interrupt_scheme(). Calling netif_device_detach() and
> dev_close() under rtnl_lock() also ensures IFF_UP is cleared and
> netif_device_present() is false so subsequent userspace up/down requests
> cannot re-enter i40e_open()/i40e_close() after rtnl_unlock().
>
> Fixes: dfc4ff644674 ("i40e: don't hold RTNL lock for the entire reset")
> Signed-off-by: Wei Liu <liuwei_sj@live.com>

[Severity: Low]
In commit dfc4ff644674 ("i40e: don't hold RTNL lock for the entire reset"),
i40e_prep_for_reset(pf, false) still acquired rtnl_lock() internally around
i40e_pf_quiesce_all_vsi(pf), so i40e_shutdown() remained protected.  The
internal rtnl_lock() was removed later without adding one in
i40e_shutdown().

Should the commit message and Fixes tag instead reference:

  Fixes: 4b208eaa8078 ("i40e: Add init and default config of software based=
 DCB")

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/et=
hernet/intel/i40e/i40e_main.c
> index ccf0df80165fe..9bd6e09acd0a0 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_main.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_main.c

[ ... ]

> @@ -16611,6 +16613,18 @@ static void i40e_shutdown(struct pci_dev *pdev)
>  	    pf->wol_en)
>  		i40e_enable_mc_magic_wake(pf);
> =20
> +	/* Hold RTNL lock across netdev detach/close, reset preparation, and
> +	 * interrupt scheme teardown to prevent racing with concurrent
> +	 * ndo_stop/ndo_open calls (e.g. during reboot -f).
> +	 */
> +	rtnl_lock();
> +	i40e_pf_for_each_vsi(pf, v, vsi) {
> +		if (vsi->netdev) {
> +			netif_device_detach(vsi->netdev);
> +			dev_close(vsi->netdev);
> +		}
> +	}
> +

[Severity: Medium]
Can calling dev_close(vsi->netdev) unconditionally here trigger an invalid
free_irq() and out-of-range MMIO accesses when the VSI was already quiesced
by an unrecovered PCIe error?

i40e_pci_error_detected() -> i40e_io_suspend() quiesces VSIs by calling
ndo_stop() directly, which sets __I40E_VSI_DOWN and frees IRQs while leaving
IFF_UP set, and then clears I40E_FLAG_MSIX_ENA via
i40e_reset_interrupt_capability().

If recovery fails and i40e_shutdown() later runs, dev_close() re-enters
i40e_vsi_close(), which skips i40e_down() but still calls
i40e_vsi_free_irq().  With I40E_FLAG_MSIX_ENA clear, i40e_vsi_free_irq()
takes its unguarded else branch, calls free_irq(pf->pdev->irq, pf) on an
unrequested IRQ (triggering a warning in __free_irq()), and reads/writes
I40E_QINT_RQCTL(2047) and I40E_QINT_TQCTL(2047) past the 0..1535 queue
register range.

Guarding i40e_vsi_free_irq() (or skipping dev_close() when
__I40E_VSI_DOWN is already set) would avoid re-entering the IRQ teardown.

[Severity: Medium]
Can this dev_close(vsi->netdev) also double-free pf->pdev->irq in MSI or
legacy interrupt mode after a failed i40e_reset_and_rebuild()?

When i40e_reset() or i40e_rebuild() fails before i40e_pf_unquiesce_all_vsi(=
),
i40e_quiesce_vsi() has already freed pf->pdev->irq and set __I40E_VSI_DOWN
while leaving IFF_UP set.  On a subsequent shutdown, dev_close() invokes
i40e_vsi_close() -> i40e_vsi_free_irq(), which unconditionally calls
free_irq(pf->pdev->irq, pf) a second time and hits the warning in
__free_irq().

[ ... ]

> @@ -16623,11 +16637,6 @@ static void i40e_shutdown(struct pci_dev *pdev)
>  	    !test_bit(I40E_FLAG_MSIX_ENA, pf->flags))
>  		free_irq(pf->pdev->irq, pf);

[Severity: Medium]
Will this recovery-mode free_irq(pf->pdev->irq, pf) now double-free the IRQ
when an MSI or legacy-mode adapter transitioned into firmware recovery mode
while an interface was up?

In that case, i40e_rebuild() re-requests pf->pdev->irq via
i40e_setup_misc_vector_for_recovery_mode() and returns without unquiescing
VSIs or clearing IFF_UP.  The newly added dev_close(vsi->netdev) above
already frees pf->pdev->irq through i40e_vsi_free_irq(), so this call frees
it a second time and triggers a warning in __free_irq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209090803.1311=
5-1-reat.xyz@gmail.com?part=3D1
