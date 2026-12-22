Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4452606A334
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 17:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qomfFvHD;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G0+v/i0r
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C03E5608F0;
	Tue, 22 Dec 2026 17:21:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PCBqvZvrQrTM; Tue, 22 Dec 2026 17:21:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D9B54608F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797960098;
	b=AqsWVVjxiI12qafRqQPHPYqhULX3AG/iA4abPkUEy6z4u+KkaQrHk7mPiCT7vZzcL6xt
	 iro2gIc579bbdjfVC9FR47brlJabYjvGBfyFBscxKM6ozMw5RUB8ITIouorOLFw82jkJn
	 fsjZUlhmBuuC0Q1sql1KPa2xgeLAyk0kon9s5OXUxz1O6Ikk1euS4wN08ztwUsisr371g
	 lDMotfz6y0k6T+96U3MxTFqrZBoEjoBfJLyXDSFKYtQCOzu23CQZ/E/5qu9ftznYpVW7s
	 QeRcTrB8DcaF7NE7xTovYIztJHIoiKHX/cPl+pqJzjg++qO+ZnXE9yFBxhlyhZK90BQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797960098;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=UqpFZ8cR4FdjRBTwXijykIzXFIT2YqvGCKuqoXPixXw=;
	b=OembdsB3B8jGeqDWhohVz1PF9TpEjhgWKbcuPeDUarM7xoIb58DO0DSqRF6wdQjbdAvh
	 Beu2EB3YNYhimx4urBircQhecG6vqLknW1hWsVZq1wd+K4URjqs4m/M5YfvbQfC8Ylx3S
	 LLCbc5fcZ7tUUWnp6qkMGNtaPaG7zj/+WxaCkVktllImkA+NtwJbIuDxzu76iKUdlb4l6
	 I91Wi7sMsOArTspZZFx9J+bIv65YndXkRRKk7q9ndN698OBDzcZ2vWpOz5mFACTi2oFpv
	 8OlfHVw56g3+b+ep+2R6D6QMm8PCGvjQ7MEJLOzspZz/OJ+lBKn/aEDoGSQK4Vbmliw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="G0+v/i0r";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797960098;
	bh=UqpFZ8cR4FdjRBTwXijykIzXFIT2YqvGCKuqoXPixXw=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qomfFvHDxBelNv9RWyIR6YK47VsHe30wnSPpmgMNjdkf0zZvwChAoKWqyXA16roqb
	 qKd8A1eizyaljEZn1hHbGdQ4YmggChgclG19gRG1zZzS8qh6o3/RQR0QA7w4qSG5Xd
	 I6G0RRnhkGQTxtjYfUGzh2DJ59cJp4Wnaz2INZahUQrGwznsZnoIXcNsbSVIj/lD8u
	 FlWZWmSz7+Hq6y2QDlcPevcTUtybREL6csoAYcSU9dbYmCHvb+ts+Gew9qWQ1mQ+BF
	 bGfvo7cbJ7VjPWIIp+puFucKq67wXGHrTXdP+ZNr3dcXf3qq+mjIvYs4vMMQa7tL+s
	 ARw6WIDTApnyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D9B54608F3;
	Tue, 22 Dec 2026 17:21:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D1F7B9DF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:21:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B86E9608F3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:21:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id czsHIx5MeBzY for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 17:21:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9F5F5608F0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.19
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=G0+v/i0r
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9F5F5608F0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797960097; x=1829496097;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=UqpFZ8cR4FdjRBTwXijykIzXFIT2YqvGCKuqoXPixXw=;
 b=G0+v/i0rsRxAWFSLrVNR41aFsxlDP6l5PCtlBAECg+/mwZMtKRzLe5U3
 p3nbSu45gVEl5vS+/Ew6UZe81Qynnf6iQM67l39nb5BkUjg6dK9QWlaI4
 7+9nK4deww5rb54eV8spK1oPLcO7OkLi94hSojhFmFUdNey+tMBnv9Y9X
 eOuwMzEV72R21WthvwwS0RK9thYiejbb3HLo8Wrcpduz92dCj4uwzn/f7
 9ndMowFYtQhOzcs1NH3YsGxM+TpcoMECcbh/F/vDfv9dyJnzBDToXyxko
 iJsmZyGb0g+umnyPXv/sVJR2qXNJlyn3qOhnBU7KddU2eJYWkYHAXLnJz A==;
X-CSE-ConnectionGUID: NP/gEcBjSfCU8LT/Q51oFQ==
X-CSE-MsgGUID: HSWveqKXSDKFFSLFWcFxLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7093217"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7093217"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:21:36 -0800
X-CSE-ConnectionGUID: LDqfoS59QBaSvP+OkPxZbw==
X-CSE-MsgGUID: iHT7rIP1SjiZp3FpPVaYEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19805669"
Received: from mszycik-mobl1.ger.corp.intel.com (HELO [10.94.249.113])
 ([10.94.249.113])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:21:34 -0800
Message-ID: <aca55309-59aa-4b8a-8a5f-ec9e45326dc8@linux.intel.com>
Date: Tue, 22 Dec 2026 18:21:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v7 08/13] ice: use plain alloc/dealloc for
 ice_ntuple_fltr
To: sashiko-reviews@lists.linux.dev, intel-wired-lan@lists.osuosl.org
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
 <20261218140021.20529-9-marcin.szycik@linux.intel.com>
 <sashiko-outbox-277892@kernel.org>
Content-Language: en-US
From: Marcin Szycik <marcin.szycik@linux.intel.com>
In-Reply-To: <sashiko-outbox-277892@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18.12.2026 15:20, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] ice: unfenced ntuple and ACL teardown in ice_remove()
>   recovery path
> - [Medium] ice: ice_deinit_acl() sends ACL AdminQ commands in
>   recovery-mode ice_remove()
> - [Low] ice: unnecessary ICE_FLAG_FDIR_LOCK_INITED flag for
>   hw->fdir_fltr_lock
> --
> 
> commit 2e309ba79fb146791b1eac6791dc2c23f9bb2f4f
> Author: Marcin Szycik <marcin.szycik@linux.intel.com>
> 
> ice: use plain alloc/dealloc for ice_ntuple_fltr
> 
> This commit converts struct ice_ntuple_fltr from devm_kzalloc_obj() to
> kzalloc_obj(), adds ice_fdir_free_sw_fltrs() to free the software filter
> list on teardown paths that skip regular FDir deinit, and moves
> hw->fdir_fltr_lock init/destroy to ice_init_pf()/ice_deinit_pf() tracked
> by ICE_FLAG_FDIR_LOCK_INITED.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
>> index 4f35defed347e..72ff6bba2a332 100644
>> --- a/drivers/net/ethernet/intel/ice/ice.h
>> +++ b/drivers/net/ethernet/intel/ice/ice.h
>> @@ -529,6 +529,7 @@ enum ice_pf_flags {
>>  	ICE_FLAG_GNSS,			/* GNSS successfully initialized */
>>  	ICE_FLAG_DPLL,			/* SyncE/PTP dplls initialized */
>>  	ICE_FLAG_LLDP_AQ_FLTR,
>> +	ICE_FLAG_FDIR_LOCK_INITED,	/* hw->fdir_fltr_lock is initialized */
>>  	ICE_PF_FLAGS_NBITS		/* must be last */
>>  };
> 
> [Severity: Low]
> Is ICE_FLAG_FDIR_LOCK_INITED needed if hw->fdir_fltr_lock and
> hw->fdir_list_head are initialized in ice_allocate_pf() instead of
> ice_init_pf()?
> 
> struct ice_hw is embedded in struct ice_pf, which is allocated once in
> ice_allocate_pf() before the recovery-mode branch in ice_probe() and freed
> in ice_devlink_free() after ice_remove() returns.  Initializing
> hw->fdir_fltr_lock and hw->fdir_list_head in ice_allocate_pf() and calling
> mutex_destroy() in ice_devlink_free() keeps the lock valid for the full PF
> lifetime, eliminates the flag and its teardown guards in ice_unload() and
> ice_remove(), and avoids calling mutex_destroy() twice when ice_remove()
> runs ice_deinit_pf() after a failed devlink reinit.

The flag is deliberate. It tracks the real lifetime of the lock (set next to
mutex_init(), cleared next to mutex_destroy()), and it replaced a hw->port_info
proxy that was wrong after a failed devlink reinit. ICE_FLAG_GNSS/ICE_FLAG_DPLL
do the same for their features.

Moving the init to ice_allocate_pf() would not remove the need for a "PF went
through normal init" guard in the recovery-mode branch of ice_remove(). The
same guard also protects ice_free_flow_profs(ICE_BLK_ACL), whose fl_profs[]
lists are initialized only by ice_init_hw(), which a recovery-mode probe skips.
The flag is also used in ice_unload(), ice_deinit_acl() and ice_remove_arfs().

The second mutex_destroy() after a failed reinit is harmless (no-op on an
unlocked mutex, also with DEBUG_MUTEXES), and the same already happens upstream
to sw_mutex, avail_q_mutex, vfs.table_lock and others in ice_deinit_pf(). This
is not a functional defect, and the rework would be a lifetime redesign of
similar size, so I'd rather keep the current form.

> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
>> index 6fd30208e0d52..a6c4d86365610 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_main.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> 
> [ ... ]
> 
>> @@ -5543,6 +5559,16 @@ static void ice_remove(struct pci_dev *pdev)
>>  
>>  	if (ice_is_recovery_mode(&pf->hw)) {
>>  		ice_service_task_stop(pf);
>> +		/* A PF that loaded normally may have entered recovery mode
>> +		 * since; free its plainly-allocated ACL state and SW ntuple
>> +		 * filter list. Only if ice_init_pf() ran and initialized
>> +		 * hw->fdir_fltr_lock; a PF that probed directly in recovery
>> +		 * mode skipped it and has neither.
>> +		 */
>> +		if (test_bit(ICE_FLAG_FDIR_LOCK_INITED, pf->flags)) {
>> +			ice_deinit_acl(pf);
>> +			ice_fdir_free_sw_fltrs(pf);
>> +		}
>>  		scoped_guard(devl, priv_to_devlink(pf)) {
>>  			ice_deinit_devlink(pf);
>>  		}
> 
> [Severity: Medium]
> Can this leak plainly allocated struct ice_ntuple_fltr entries and race on
> hw->acl_tbl because vsi->netdev is still registered?
> 
> Unlike ice_unload(), the recovery-mode branch of ice_remove() does not
> call ice_unregister_netdev() or hold rtnl_lock() before tearing down ACL
> and FDir state.  When a normally probed PF enters recovery mode at runtime
> (or suffers PCIe surprise removal, where rd32(hw, GL_MNG_FWSM) returns
> 0xFFFFFFFF), concurrent ethtool calls can still run:
> 
> CPU0                              CPU1
> ice_remove()
>   ice_fdir_free_sw_fltrs()
>     mutex_lock(&hw->fdir_fltr_lock)
>     clear_bit(ICE_FLAG_FD_ENA, ...)
>     /* frees hw->fdir_list_head */
>     mutex_unlock(&hw->fdir_fltr_lock)
>                                   ice_set_features()  /* rtnl */
>                                     ice_vsi_manage_fdir(vsi, true)
>                                       set_bit(ICE_FLAG_FD_ENA, ...)
>                                   ice_add_ntuple_ethtool()  /* rtnl */
>                                     input = kzalloc_obj(*input)
>                                     mutex_lock(&hw->fdir_fltr_lock)
>                                     /* inserts into hw->fdir_list_head */
>                                     mutex_unlock(&hw->fdir_fltr_lock)
>   ice_deinit_devlink()
>   return  <-- input leaked
> 
> Because struct ice_ntuple_fltr is now allocated with kzalloc_obj() rather
> than devm_kzalloc_obj(), any filter inserted after ice_fdir_free_sw_fltrs()
> is permanently leaked when ice_remove() returns.  In addition, calling
> ice_deinit_acl() without rtnl_lock() or hw->fdir_fltr_lock races with
> concurrent ethtool readers of hw->acl_tbl in ice_add_ntuple_ethtool() and
> ice_del_ntuple_ethtool(), causing a use-after-free while
> ice_acl_destroy_tbl() frees hw->acl_tbl.
> 
> Commit "ice: add ACL reset recovery and NTUPLE feature toggle" later in
> this series adds locking around ACL teardown, but this recovery-mode
> branch still leaves vsi->netdev registered and the struct ice_ntuple_fltr
> leak unfixed.

This is a pre-existing gap and the series does not widen it.

The recovery-mode early return in ice_remove() comes from upstream 1de25c6b984d
("ice: support FW Recovery Mode"). It never unregisters the netdev of a PF that
probed normally, so the netdev outlives the devres-freed pf and any ethtool/ndo
call after remove is already a use-after-free at the base.

This patch only adds SW frees of the ACL state and the ntuple list inside that
existing branch, to keep the cleanup devres used to do. It neither adds nor
removes netdev handling, so it makes the branch strictly better. The leak needs
an ethtool add during the few instructions of ice_deinit_devlink(); the same
add a moment later is the pre-existing use-after-free.

The hw->acl_tbl race does not exist at this patch: the only ethtool users are
NULL tests (ice_add_ntuple_ethtool(), ice_del_ntuple_ethtool()) that don't
dereference it, and ACL entries are not added until later patches. From patch
11 on, ice_deinit_acl() runs under hw->fdir_fltr_lock.

The real fix is a separate net patch: take the early return only for a PF that
probed in recovery mode, and send a normally probed PF through ice_unload(), so
unregister_netdev() runs first.

> [Severity: Medium]
> Does calling ice_deinit_acl() here send ACL AdminQ commands to firmware
> that is in recovery mode?
> 
> Unlike ice_fdir_free_sw_fltrs(), ice_deinit_acl() unconditionally calls
> ice_acl_rem_flows() and ice_acl_destroy_tbl(), which issue AdminQ commands
> (ice_flow_rem_prof(), ice_aq_query_acl_scen(), ice_acl_destroy_scen(), and
> ice_aq_dealloc_acl_tbl()) even if no ACL rules were ever configured, since
> ice_init_acl() creates a scenario in hw->acl_tbl->scens.
> 
> When a PF enters recovery mode at runtime without ice_prepare_for_reset()
> having torn down hw->adminq, those commands fail with spurious dev_err()
> logs, leave stale ice_flow_prof entries on hw->fl_profs[ICE_BLK_ACL], and
> each unresponsive AdminQ command polls ice_sq_done() for
> ICE_CTL_Q_SQ_CMD_TIMEOUT (1 second), stalling ice_remove() for several
> seconds under the PCI device lock.  A software-only ACL cleanup helper
> would avoid touching the AdminQ in recovery mode.

The call is intentional and the worst case is a bounded delay.

It keeps the ACL table/scenario state of a PF that entered recovery after a
normal load from leaking now that it is no longer devres managed. The commands
are best-effort. A later patch (patch 10) adds ice_free_flow_profs(ICE_BLK_ACL)
in this branch as a SW-only backstop. At this point in the series, no ACL flow
profiles can exist yet, because the ethtool ACL path is not wired up, so the
claimed stale fl_profs[ACL] entries do not exist here; only the scenario/table
deallocation commands are sent.

The delay is bounded: at most 1s per command, and once the AQ send queue (ATQ)
is full, every further command fails at once with -ENOSPC. On the common way
into recovery (through a reset), the ACL table has already been torn down in
ice_prepare_for_reset(), so removal sends no ACL commands.

Marcin
