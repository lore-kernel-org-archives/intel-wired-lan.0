Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A394606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=72qhdUm+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asjl15rr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ED73E822CF;
	Fri, 18 Dec 2026 14:20:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Ph5GrBEemrE; Fri, 18 Dec 2026 14:20:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3538D82359
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603610;
	b=G9VoLl8ujJDDxqEseGQwjVu/KniJYFtoUplkEii662OSuMcUDAQDL4DQjuHCzByqjcVy
	 mqxK2Dz8nHTP5jHS9d2ThbEVRYfHmvVxKjoKNtGozowCTAFH/+e0bmyFkarPwN6BxVBpm
	 XcjYBljA0sPE2oIWXTuUQE3bMbiWiDApN6wyFQXsfjrIPsN+7iGkowPuiX9GbaLC3B/An
	 46U+QPfby/bsIf/zdqNt00IxTiB3yMzvOJ3ubJPf3hKo0ciJ3gT8MSGpb4qsUlH31DLr7
	 gTakjuUnibqQhRFzVYSbv50mBQd8h0B4v2+QUMGaTcVLxp/2JWDCZgsRqMLJ8UIpViw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603610;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=Wa879ik6LENWeiBJK229zM/UvWfdb/OSgYb35h+6VXs=;
	b=FX2ByNcMf2bBO++24grLMwaVnBsgY/eSzN/H+rG3aK04osXIopayf84OhOX07jX+l/R9
	 lkK4Y17W2Ia+EmOQgiNu6JPAEEv6TdAylN81Dq4wq7fp9P6zq+Kdi9rYgkABItm5E5dV7
	 vIimxun3qZsuOuXWetsNom6t4Iz4UG8SfXuahePd3pbLVM9zd+AgjzbMwmNZFNoHiVJfU
	 /FFbxcVI0HzMTedrITHpw4eS8MA9obycPGd4bWGmfjRV2zPcwcU4HoDujS3Myot3HE2as
	 szlMz8n8eMO9UxV5XSfawxYOycFD1qSISWosdEfx1CxpwQKUIqSFZaf/b9Z8fAFmrvQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797603610;
	bh=Wa879ik6LENWeiBJK229zM/UvWfdb/OSgYb35h+6VXs=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=72qhdUm+LRV5zusImevNbtfCT719FyQKMIz258qJlZcC4Reaek0quE60HZ5glHPsY
	 4gpkf6P3lq0N6BHaQV6/jQqd59iIL8SqAAwhTxS3hJ6bM8YA+FQ2lmgJZ5wN7Irm0g
	 ynC1T5Y5oGemAKHQdbC+Cj0uFu+nIOkLKTTT54vpSgw7/ClKzzCgTJq1htei1eOMZi
	 WFKNs7C4Uxtj0a/a0Ir7YQtBvBlxHdGwiQAO7WpusEy8jsPaIit6Jq6ZjeO5PUEJfq
	 075jZ3S4fR/gYA58WGjGc2Zs2F5lph+qJuYnLIf7AAUffs3EiOIEqE416fFgki2k8G
	 fn7v7bkH9cP7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3538D82359;
	Fri, 18 Dec 2026 14:20:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B31A364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:20:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2D37440C9A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:20:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZF9FEKy6_Sps for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:20:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 36F6A40C92
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=asjl15rr
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 36F6A40C92
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:20:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 82C1F4300D;
 Fri, 18 Dec 2026 14:20:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 535F41F000DE;
 Fri, 18 Dec 2026 14:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797603606;
 bh=Wa879ik6LENWeiBJK229zM/UvWfdb/OSgYb35h+6VXs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=asjl15rrbF5t/wuRLuacOLStFUQA6m2QfVtkw9xrZGQU90fAKROaOiRIZZkEYaF96
 yz1sHd2kMDwpPwOygiRJCZctJxV+iE9SM+CqwzXCveTCspJOafLJTRkBesuYMLTqhC
 fdr0tEs0LgMy5cuY0eRSmkZfhjQKLGtesc/UtPtte0LBSp4NZeF3pQUfzqEyGEUhp/
 cfhPoUh+N9+4jxqjqjas4bOUhdIKIxMWxbIILLvq2blf6uny8hy+b2PvddMFD+RVnA
 GlUJ2FdVtgjJgotiagxSjaqBJUiTeldl17awyEo7qSMvW9bKYfprxznODCBV0CsVDJ
 sKdIPtusx86ew==
Message-ID: <sashiko-outbox-277892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v7 08/13] ice: use plain alloc/dealloc for
 ice_ntuple_fltr
To: "Marcin Szycik" <marcin.szycik@linux.intel.com>,
 intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261218140021.20529-9-marcin.szycik@linux.intel.com>
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
 <20261218140021.20529-9-marcin.szycik@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:20:05 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ice: unfenced ntuple and ACL teardown in ice_remove()
  recovery path
- [Medium] ice: ice_deinit_acl() sends ACL AdminQ commands in
  recovery-mode ice_remove()
- [Low] ice: unnecessary ICE_FLAG_FDIR_LOCK_INITED flag for
  hw->fdir_fltr_lock
--

commit 2e309ba79fb146791b1eac6791dc2c23f9bb2f4f
Author: Marcin Szycik <marcin.szycik@linux.intel.com>

ice: use plain alloc/dealloc for ice_ntuple_fltr

This commit converts struct ice_ntuple_fltr from devm_kzalloc_obj() to
kzalloc_obj(), adds ice_fdir_free_sw_fltrs() to free the software filter
list on teardown paths that skip regular FDir deinit, and moves
hw->fdir_fltr_lock init/destroy to ice_init_pf()/ice_deinit_pf() tracked
by ICE_FLAG_FDIR_LOCK_INITED.

> diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/=
intel/ice/ice.h
> index 4f35defed347e..72ff6bba2a332 100644
> --- a/drivers/net/ethernet/intel/ice/ice.h
> +++ b/drivers/net/ethernet/intel/ice/ice.h
> @@ -529,6 +529,7 @@ enum ice_pf_flags {
>  	ICE_FLAG_GNSS,			/* GNSS successfully initialized */
>  	ICE_FLAG_DPLL,			/* SyncE/PTP dplls initialized */
>  	ICE_FLAG_LLDP_AQ_FLTR,
> +	ICE_FLAG_FDIR_LOCK_INITED,	/* hw->fdir_fltr_lock is initialized */
>  	ICE_PF_FLAGS_NBITS		/* must be last */
>  };

[Severity: Low]
Is ICE_FLAG_FDIR_LOCK_INITED needed if hw->fdir_fltr_lock and
hw->fdir_list_head are initialized in ice_allocate_pf() instead of
ice_init_pf()?

struct ice_hw is embedded in struct ice_pf, which is allocated once in
ice_allocate_pf() before the recovery-mode branch in ice_probe() and freed
in ice_devlink_free() after ice_remove() returns.  Initializing
hw->fdir_fltr_lock and hw->fdir_list_head in ice_allocate_pf() and calling
mutex_destroy() in ice_devlink_free() keeps the lock valid for the full PF
lifetime, eliminates the flag and its teardown guards in ice_unload() and
ice_remove(), and avoids calling mutex_destroy() twice when ice_remove()
runs ice_deinit_pf() after a failed devlink reinit.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 6fd30208e0d52..a6c4d86365610 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -5543,6 +5559,16 @@ static void ice_remove(struct pci_dev *pdev)
> =20
>  	if (ice_is_recovery_mode(&pf->hw)) {
>  		ice_service_task_stop(pf);
> +		/* A PF that loaded normally may have entered recovery mode
> +		 * since; free its plainly-allocated ACL state and SW ntuple
> +		 * filter list. Only if ice_init_pf() ran and initialized
> +		 * hw->fdir_fltr_lock; a PF that probed directly in recovery
> +		 * mode skipped it and has neither.
> +		 */
> +		if (test_bit(ICE_FLAG_FDIR_LOCK_INITED, pf->flags)) {
> +			ice_deinit_acl(pf);
> +			ice_fdir_free_sw_fltrs(pf);
> +		}
>  		scoped_guard(devl, priv_to_devlink(pf)) {
>  			ice_deinit_devlink(pf);
>  		}

[Severity: Medium]
Can this leak plainly allocated struct ice_ntuple_fltr entries and race on
hw->acl_tbl because vsi->netdev is still registered?

Unlike ice_unload(), the recovery-mode branch of ice_remove() does not
call ice_unregister_netdev() or hold rtnl_lock() before tearing down ACL
and FDir state.  When a normally probed PF enters recovery mode at runtime
(or suffers PCIe surprise removal, where rd32(hw, GL_MNG_FWSM) returns
0xFFFFFFFF), concurrent ethtool calls can still run:

CPU0                              CPU1
ice_remove()
  ice_fdir_free_sw_fltrs()
    mutex_lock(&hw->fdir_fltr_lock)
    clear_bit(ICE_FLAG_FD_ENA, ...)
    /* frees hw->fdir_list_head */
    mutex_unlock(&hw->fdir_fltr_lock)
                                  ice_set_features()  /* rtnl */
                                    ice_vsi_manage_fdir(vsi, true)
                                      set_bit(ICE_FLAG_FD_ENA, ...)
                                  ice_add_ntuple_ethtool()  /* rtnl */
                                    input =3D kzalloc_obj(*input)
                                    mutex_lock(&hw->fdir_fltr_lock)
                                    /* inserts into hw->fdir_list_head */
                                    mutex_unlock(&hw->fdir_fltr_lock)
  ice_deinit_devlink()
  return  <-- input leaked

Because struct ice_ntuple_fltr is now allocated with kzalloc_obj() rather
than devm_kzalloc_obj(), any filter inserted after ice_fdir_free_sw_fltrs()
is permanently leaked when ice_remove() returns.  In addition, calling
ice_deinit_acl() without rtnl_lock() or hw->fdir_fltr_lock races with
concurrent ethtool readers of hw->acl_tbl in ice_add_ntuple_ethtool() and
ice_del_ntuple_ethtool(), causing a use-after-free while
ice_acl_destroy_tbl() frees hw->acl_tbl.

Commit "ice: add ACL reset recovery and NTUPLE feature toggle" later in
this series adds locking around ACL teardown, but this recovery-mode
branch still leaves vsi->netdev registered and the struct ice_ntuple_fltr
leak unfixed.

[Severity: Medium]
Does calling ice_deinit_acl() here send ACL AdminQ commands to firmware
that is in recovery mode?

Unlike ice_fdir_free_sw_fltrs(), ice_deinit_acl() unconditionally calls
ice_acl_rem_flows() and ice_acl_destroy_tbl(), which issue AdminQ commands
(ice_flow_rem_prof(), ice_aq_query_acl_scen(), ice_acl_destroy_scen(), and
ice_aq_dealloc_acl_tbl()) even if no ACL rules were ever configured, since
ice_init_acl() creates a scenario in hw->acl_tbl->scens.

When a PF enters recovery mode at runtime without ice_prepare_for_reset()
having torn down hw->adminq, those commands fail with spurious dev_err()
logs, leave stale ice_flow_prof entries on hw->fl_profs[ICE_BLK_ACL], and
each unresponsive AdminQ command polls ice_sq_done() for
ICE_CTL_Q_SQ_CMD_TIMEOUT (1 second), stalling ice_remove() for several
seconds under the PCI device lock.  A software-only ACL cleanup helper
would avoid touching the AdminQ in recovery mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218140021.2052=
9-1-marcin.szycik@linux.intel.com?part=3D8
