Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A35E606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 15:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nfX02J8F;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoeRcMop
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 529D260656;
	Mon, 14 Dec 2026 15:37:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9cnNE67hyb4H; Mon, 14 Dec 2026 15:37:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4DF4360850
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797262664;
	b=Ic5l87EfT7S3WSWIR4xG9Wzkoj0Z40wu//erMRBFODL7YJHFq7jbXaWm8GY6HF7ht1Bf
	 oyDS22XkvP1m8NiLIboKHZGT2nQ/lrVrJvtWVTm5nP8FzkcsY6I99pcvuDahSEu6UXJv9
	 vBUS6mPzoAFKq9/zwRN4vokkkTjQGAFyawG9N4PcPkpqr4nZbXTwKUPaWTDsn8acdEvmb
	 awANUYmYh2+s5VdloaTyizZ7tcZdkkSvD1YMpM10+n8IbYypSgoKzMCC3btsPL485eEPp
	 MirScCXq2Av1o1rM5TWRIgChQLGTWglI6kU353fThSQyiqVQX86cYBjmEZOpr83MqTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797262664;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=IM/hwWZSjYeZJSh7U9udB4KDe8aj8It8lz0tPPStjvQ=;
	b=Qfi3nYGH/WxaiUznnh3/K9xSu/w09dzz5n5S5JaQtle9hDBODL8cZM0EekzM8QnC5qs8
	 lfAOEjyVXS9/PTgY1txnoogZuP0F8YgwLEgH8vYU1L0CiB0KlwoccOUkZq4PuGjeUzEEO
	 nyqxW9xNV0yXWzUNMShHpyWK6tBtYTe/Z7hE9WcPe3BMGtNVO7cxOEZVp7UrNrNg2QJEE
	 UeO0JCZWQH+I0CPzUnnCQKHmOgUgzYyH8n6hKMnN/oYEpDg/75YpM9vXcBeQTFtiz+KDR
	 tUskul16X97ryta77DjVYsUHCC79VjCUu3MxyKqtYl9nJhJ9uGurFTIvHBt2tCUcBcg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoeRcMop;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797262664;
	bh=IM/hwWZSjYeZJSh7U9udB4KDe8aj8It8lz0tPPStjvQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nfX02J8FFFxz+hT8PcEJyM4GmRlwCA6E40uB1Uu9tIQ9H5jN3l2sZlahg9AvQ7KeR
	 TI4FE8CYI/zzN5Mm98ShBfgIHnpfeyc+sCOR7J5fwZPqvV7ow/9IisIPt4njj0lTxL
	 gvFCMCceR3h13vb2xFCzi2H9VXfvJFAHyL5HpIbFo4M+d2D94G9wLlrhZAlifsRmps
	 +mbXGRe3MfDy2S42VvEHQ43mmo+k9ekmELtphf2HTOFhUjOUywiiJXZqZcxVDl14Yi
	 +msbeRv0I1NjCM+nTahv4tyyN+n7WdNvF2Bj4dsk5d1q9CK+ZRK9ZJl6id/cQ8yUpZ
	 Eyf6QEKpUIU6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4DF4360850;
	Mon, 14 Dec 2026 15:37:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D708592E
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 15:37:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BD31260850
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 15:37:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RT31f0EfQJug for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 15:37:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B0D64606EE
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ZoeRcMop
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B0D64606EE
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 15:37:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BE53B4183F;
 Mon, 14 Dec 2026 15:37:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC52A1F01564;
 Mon, 14 Dec 2026 15:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797262660;
 bh=IM/hwWZSjYeZJSh7U9udB4KDe8aj8It8lz0tPPStjvQ=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=ZoeRcMopKOvPb5Pj6ucUf909Q5BrVrOlyq+gSz4UzKOhREqMr/2r3/Ipt27VRVfp7
 3yLp72COwKIgZS8seKnyeW7MX4SWSQaYNleseNImgeNrylsdouI+gAxFPr/V4R9hHT
 /WPSIeY98NCIRSg5MZBV0+hv7AZ+zX6FlYJ9GKSoIuIFSzgngiJJFbGXFXexZTPZ0L
 qAJd/Kq3gVI7m4stZ/tQoGj82nZsCa5gEUcdB89jHRalNBy8trPuny2uBFOyY8jTrb
 XhcFtMIjJVp4i13u0tJPMIPJXkE96dOucQ5y+UeAzXtJBw+stRck20g32wDC+Fboqv
 YVO6BQUHCFYHg==
Subject: Re: [PATCH net] i40e: Fix potential VSI array leak during recovery
 setup
From: netdev-bot+sashiko@kernel.org
To: liguangshuo@mail.sdu.edu.cn
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, alice.michael@intel.com,
 piotr.marczak@intel.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 15:37:39 +0000
Message-ID: <179726265948.3136.2281640349145339347@kernel.org>
In-Reply-To: <20261210151730.429354-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210151730.429354-1-liguangshuo@mail.sdu.edu.cn>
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

- [High] The fix is incomplete: the recovery error path still leaks the
  VSI.
- [Medium] pf->qp_pile is also allocated separately from the PF, and the
  recovery-mode error path leaks it in exactly the way the commit…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is on the
  same error label the patch edits.

--

i40e: Fix potential VSI array leak during recovery setup

This patch adds kfree(pf->vsi) to the err_switch_setup unwind in
i40e_init_recovery_mode(). The VSI pointer array allocated during
recovery-mode setup is now freed before i40e_free_pf() releases the PF.

> diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
> index 0cd0e5597c909..7de97d747fd1d 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_main.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
> @@ -15493,6 +15493,7 @@ static int i40e_init_recovery_mode(struct i40e_pf *pf, struct i40e_hw *hw)
>  	iounmap(hw->hw_addr);
>  	pci_release_mem_regions(pf->pdev);
>  	pci_disable_device(pf->pdev);
> +	kfree(pf->vsi);

[Severity: High]
Does this still leak the VSI itself?

When i40e_vsi_mem_alloc(pf, I40E_VSI_MAIN) succeeds, it stores a new
struct i40e_vsi in pf->vsi[v_idx]. It also allocates
vsi->af_xdp_zc_qps with bitmap_zalloc() and the tx_rings/q_vectors
arrays via i40e_vsi_alloc_arrays(). i40e_config_netdev() then allocates
the netdev and adds MAC filter entries.

Later failures still jump to the same label:

i40e_init_recovery_mode()
    v_idx = i40e_vsi_mem_alloc(pf, I40E_VSI_MAIN);
    ...
    err = register_netdev(vsi->netdev);
    if (err)
        goto err_switch_setup;
    ...
    err = i40e_setup_misc_vector_for_recovery_mode(pf);
    if (err)
        goto err_switch_setup;

On these paths the unwind now frees pf->vsi, which was the only
remaining reference to pf->vsi[pf->lan_vsi]. i40e_vsi_clear() is never
called on that VSI. If register_netdev() itself fails, the net_device
from alloc_etherdev_mq() in i40e_config_netdev() never reaches
free_netdev() either.

The recovery-mode branch of i40e_remove() does this teardown:

    unregister_netdev(vsi->netdev);
    free_netdev(vsi->netdev);
    ...
    i40e_vsi_clear(vsi);
    pf->vsi[i] = NULL;
    ...
    kfree(pf->qp_pile);
    kfree(pf->vsi);

Should the error path call i40e_vsi_clear() (and free_netdev() where
needed) before kfree(pf->vsi)?

[Severity: Medium]
Is pf->qp_pile leaked here as well?

i40e_probe() calls i40e_sw_init(), which allocates it:

i40e_sw_init()
    pf->qp_pile = kzalloc(size, GFP_KERNEL);

It then hands off to recovery mode:

i40e_probe()
    if (test_bit(__I40E_RECOVERY_MODE, pf->state))
        return i40e_init_recovery_mode(pf, hw);

Every failure in i40e_init_recovery_mode() reaches err_switch_setup,
including the first one from i40e_init_interrupt_scheme(). That label
calls i40e_free_pf() without kfree(pf->qp_pile). The normal probe unwind
(err_init_lan_hmc) and i40e_remove() both free qp_pile alongside
pf->vsi.

This is the same kind of leak the commit message describes for pf->vsi.
Could kfree(pf->qp_pile) be added here too?

>  	i40e_free_pf(pf);

[Severity: High]
This isn't a bug introduced by this patch, but this unwind label looks
like it can leave a registered netdev pointing at freed memory.

In i40e_init_recovery_mode():

    err = register_netdev(vsi->netdev);
    if (err)
        goto err_switch_setup;
    vsi->netdev_registered = true;
    i40e_dbg_pf_init(pf);

    err = i40e_setup_misc_vector_for_recovery_mode(pf);
    if (err)
        goto err_switch_setup;

i40e_setup_misc_vector_for_recovery_mode() can fail through
i40e_setup_misc_vector() in MSI-X mode, or through request_irq() in
MSI/legacy mode. In that case err_switch_setup does not call
unregister_netdev() or i40e_dbg_pf_exit(). It then frees pf->vsi and
the PF through i40e_free_pf()->devlink_free().

After that, the netdev is still registered and np->vsi->back points at
the freed pf. The debugfs "command" and "netdev_ops" files still hold pf
as their private data.

Can a later ndo or ethtool call on that interface, or a read of those
debugfs files, then use the freed pf?

The unwind is also missing the cancel_work_sync(&pf->service_task) that
i40e_remove() does before it tears down the PF.

This has been there since commit 4ff0ee1af016 ("i40e: Introduce
recovery mode support").

>  
>  	return err;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210151730.429354-1-liguangshuo%40mail.sdu.edu.cn
