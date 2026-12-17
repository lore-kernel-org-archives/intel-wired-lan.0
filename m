Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87B6606A33C
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 12:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Ytk9V/uo;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ub3vAzBn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 95A1F80F79;
	Thu, 17 Dec 2026 12:31:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bBMGcuFRyiQ4; Thu, 17 Dec 2026 12:31:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB0868107D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510699;
	b=W4HNA1k2s1DzZub3C+GtGqLhBhUbuHsqxh04N4wKTA4Et3bwrxA1OBn+85HbcWd4iG8h
	 n+pjQUuxEUBl2/Pvv69Db8rHFtKjTqPwKwPvsy5lXIme86kfsjQp3QORGczMPw6DRO68O
	 rfarAlogCmSS8yIxWqTTcl508DGcB3TRG9XyW5DXtCKrfGiGCb770VrtBi7WsDKQ6tI1g
	 daPLCRZFAJVV50i1qkAAHb5VN5CqqE+DXRu8pn80pEhXEfgGIBFsXkhAy2TwSlfrTDEIg
	 IpHOUJ9uH/vQYK1MYESPJIkqxJlna0PVxLuGVUGngSU9U4gGOq6WHKeWQYZodSUEaKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510699;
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
	bh=hbzHCB20hstdkBlreXwiiGQkYDKAGO6StuNVOXDZvJM=;
	b=TRpCblh2qB6admGQ/1sZYdEEfmOq4ZN0M3lD9eN1QKGwvNPHfAR64Re2lJv3qILfo+ZK
	 L8bpqqSA4e75+dWbdRnLz5zWVO79FQEBTIK0biiKNq2uy3l631yI7aeAIQN2iOHR3SblU
	 QCnqN6DZAT0/EQi09vKx2l5RK1VZU4yXKuCLTJ4qDQ0l3g3FJxbBLxlYP/gaLO4axR4iw
	 XdJE2l0RwL03wIdha/9nBJ1jhZ+JcLZX6X0S56VMmDXeP/0ECnnJZ99w4e46J5yAiUcbJ
	 KkGcIpw8hNVypJBJwe6RUcuHHKxSst4u0NYxTiyfQdyoduiiW1b/heUQFhaUHf/tcKg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797510699;
	bh=hbzHCB20hstdkBlreXwiiGQkYDKAGO6StuNVOXDZvJM=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ytk9V/uo8P2NllcNY8rNYvpqWl9hKPfOwZC2QTQ4NsP3rtYa3vWwVIa5D4lSU2I5b
	 XozQ9uAhKW+/bZvIJfpho03F/7LdrWX+i5pgVASQfPWYCFitKOVEdytuFxgZrDSdkG
	 sfrbY4YKP7E3oss30LaMdawlR3r4a5SLlakK72tHwMrMw6stuVc4SfWeyipSiz9FEL
	 s/vAF2Wp/oAVFBJcZf4oSozWEBIb4S5QiIgWH8h1KVblQAXcLU7UTYq0PDeJPGAfy2
	 SgWXEq18qxFSiwRxrNoWfrQYyF8ymOpDJCQbu6IVXqKlNKcHGU8ivOzVPVZ1WG7NlS
	 OwGw5MvjlraAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB0868107D;
	Thu, 17 Dec 2026 12:31:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1175BD7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 12:31:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 02FEF40C66
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 12:31:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MCh9ZuNhm8_f for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 12:31:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8D65F40722
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=198.175.65.14
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.14;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=Ub3vAzBn
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8D65F40722
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 12:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797510697; x=1829046697;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=hbzHCB20hstdkBlreXwiiGQkYDKAGO6StuNVOXDZvJM=;
 b=Ub3vAzBnevYKCT+XeQlHo+shWRVewyyaHkRXFpmvrQ3m5eyENGLXBHqD
 X8rdUcY8DwUJYga/tdRsOkzRlUy0p8IvgyF+Ao9w+gPWy2EH8pP3+lyP9
 tKLXRoVa9pS6wOOUgEIsALLdUynibt7sSD9hTFZ8Pi50VCZQpIhE0qcz5
 E1fcAgB80Zm+e0O4BzJKlsVs9gdtyWc4UqcHZd6wMqeVSE6T6HgUfaISi
 dOeKNcR/sa3WCENETrosYMT08LMN6WNICBUelQM1lZOTV+gpRt2To7D7O
 GnXjSk+5RgFZJif3mXznkpIMubtOk8pUSbWJQtwINS9DDHXRPlBkBJqNQ g==;
X-CSE-ConnectionGUID: VdAwFP0ATz6f9KoGBTJNgg==
X-CSE-MsgGUID: BZjcUJJqTxCI3dD/eoLenA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6569588"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6569588"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:31:36 -0800
X-CSE-ConnectionGUID: xbTyajGjSpeTz3dRo1+BXQ==
X-CSE-MsgGUID: l38ynQ08R0iSWF7PcbYofA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19401485"
Received: from mszycik-desk.igk.intel.com (HELO [10.217.160.251])
 ([10.217.160.251])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:31:36 -0800
Message-ID: <2387b2a6-a81d-4c6c-a806-3d898ee8a178@linux.intel.com>
Date: Thu, 17 Dec 2026 13:31:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v6 11/13] ice: add ACL reset recovery and NTUPLE
 feature toggle
To: intel-wired-lan@lists.osuosl.org
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
 <20261215191529.23032-12-marcin.szycik@linux.intel.com>
 <sashiko-outbox-271365@kernel.org>
Content-Language: en-US
From: Marcin Szycik <marcin.szycik@linux.intel.com>
In-Reply-To: <sashiko-outbox-271365@kernel.org>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15/12/2026 20:42, sashiko-bot@kernel.org wrote:

(...)

> [Severity: Medium]
> Does this error path leak the Flow Director hardware profile configured by
> ice_cfg_fdir_xtrct_seq()?
> 
> When hw->fdir_fltr_cnt[flow] is zero and the replacement rule is
> non-perfect, ice_cfg_fdir_xtrct_seq() replaces the default 4-tuple profile
> in hardware and clears hw->fdir_perfect_fltr. If ice_fdir_write_all_fltr()
> or ice_ntuple_update_list_entry() then fails, jumping straight to
> release_lock without calling ice_fdir_do_rem_flow() leaves the unused
> non-perfect profile programmed and hw->fdir_perfect_fltr cleared, causing
> aRFS to return -EOPNOTSUPP for that flow type until reset or NTUPLE toggle.
> 
> [Severity: Medium]
> Can this ACL-to-FDir replacement race with a reset tearing down the control
> VSI's Tx ring?
> 
> ice_add_ntuple_ethtool() checks ice_is_reset_in_progress() before taking
> hw->fdir_fltr_lock and does not recheck it after acquiring the lock. Unlike
> the normal FDir path, which calls ice_ntuple_update_list_entry() (and its
> locked reset check) before programming hardware, this branch calls
> ice_fdir_write_all_fltr() first:
> 
> CPU0                                 CPU1
> ice_add_ntuple_ethtool()
>   ice_is_reset_in_progress() == false
>                                      ice_reset_subtask()
>                                        set reset-in-progress bit
>                                        ice_prepare_for_reset()
>                                          mutex_lock(&hw->fdir_fltr_lock)
>                                          ...
>                                          mutex_unlock(&hw->fdir_fltr_lock)
>                                          ice_pf_dis_all_vsi()
>                                            ice_dis_vsi(ctrl_vsi)
>                                              ice_vsi_close(ctrl_vsi)
>                                                ice_free_tx_ring()
>   mutex_lock(&hw->fdir_fltr_lock)
>   ice_fdir_write_all_fltr()
>     ice_prgm_fdir_fltr(ctrl_vsi, ...)  <-- use-after-free on tx_rings[0]

Looks valid and worth fixing.

> For ICE_VSI_CTRL, ice_dis_vsi() closes the VSI and frees its Tx ring
> without holding rtnl_lock or hw->fdir_fltr_lock, so ice_prgm_fdir_fltr()
> can write to tx_ring->tx_buf and tx_ring->desc concurrently with their
> deallocation. In addition, if a reset begins between
> ice_fdir_write_all_fltr() and ice_ntuple_update_list_entry(), the -EBUSY
> return causes a rollback ice_fdir_write_all_fltr(..., false) during the
> reset instead of keeping SW in sync via __ice_ntuple_update_list_entry().
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethernet/intel/ice/ice_flow.c
>> index dedfbbabbbe74..4071ecb30007a 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_flow.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_flow.c
> 
> [ ... ]
> 
>> @@ -1683,12 +1678,106 @@ static int ice_flow_acl_disassoc_scen(struct ice_hw *hw,
>>  	}
>>  
>>  	err = ice_aq_program_acl_prof_xtrct(hw, prof_id, &buf, NULL);
>> +	if (!err)
>> +		clear_bit(prof_id, hw->acl_hw_prof_assoc);
>>  
>>  out:
>>  	ice_release_change_lock(hw);
>>  	return err;
>>  }
> 
> [ ... ]
> 
>> +void ice_flow_acl_reset_pf_profs(struct ice_hw *hw)
>> +{
>> +	for (u8 prof_id = 0; prof_id < ICE_ACL_MAX_PROF; prof_id++) {
>> +		if (hw->reset_ongoing)
>> +			break;
>> +		ice_flow_acl_reset_prof_id(hw, prof_id);
>> +	}
>> +}
> 
> [Severity: Medium]
> Does ice_flow_acl_reset_pf_profs() need to take the device-wide write
> change lock 128 times on every probe without aborting on persistent errors?
> 
> At probe, ice_acl_create_hw() runs this 128-profile scan before checking
> whether ACL table creation is even supported, and
> ice_flow_acl_reset_prof_assoc() unconditionally acquires
> ICE_CHANGE_LOCK_RES_ID for write before querying the profile. Because
> ice_acquire_res() busy-waits with mdelay(10) up to 1 second per lock
> attempt and ice_flow_acl_reset_prof_id() discards all errors, devices
> without ACL support still execute 128 lock-query-unlock cycles and a
> persistent change-lock or AdminQ timeout without hw->reset_ongoing set can
> stall probe for over two minutes while holding devl_lock and
> hw->fdir_fltr_lock. Querying unlocked first and breaking on persistent or
> unsupported-opcode errors would avoid the unnecessary write-lock traffic
> and timeouts.
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
>> index 01ab68704f2bc..f3b9c12c77988 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_main.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> 
> [ ... ]
> 
>> @@ -8002,6 +8111,46 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
>>  		ice_rebuild_arfs(pf);
>>  	}
>>  
>> +	mutex_lock(&hw->fdir_fltr_lock);
>> +	if (hw->acl_prof) {
>> +		/* The stale HW table SW state left by the reset was already
>> +		 * dropped in ice_prepare_for_reset(); hold fdir_fltr_lock
>> +		 * across the hw->acl_prof check, recreating the HW
>> +		 * table/scenario and replaying flow profiles from preserved
>> +		 * SW state, so a concurrent ethtool ACL add cannot race the
>> +		 * check or see half-rebuilt state. Rebuild regardless of
>> +		 * ICE_FLAG_ACL_ENA, since replaying while ntuple is disabled
>> +		 * is already a no-op, and this keeps HW state consistent
>> +		 * with the preserved SW state for whenever it is
>> +		 * re-enabled.
>> +		 *
>> +		 * hw->acl_tbl is always NULL here: ice_prepare_for_reset()
>> +		 * for this reset already freed it, and ice_init_acl() does
>> +		 * not create a table while a reset is in progress.
>> +		 *
>> +		 * If the DDP package reload failed and the PF entered Safe
>> +		 * Mode, ACL cannot be used (probe skips ACL init in Safe
>> +		 * Mode too), so only drop the preserved SW state.
>> +		 */
>> +		if (ice_is_safe_mode(pf)) {
>> +			err = -EOPNOTSUPP;
>> +		} else if (!ice_acl_create_hw(pf, false)) {
>> +			err = ice_acl_replay_flows(hw);
>> +			if (!err)
>> +				err = ice_acl_replay_fltrs(pf);
>> +		} else {
>> +			err = -EIO;
>> +		}
>> +
>> +		if (err) {
>> +			dev_err(dev, "Failed to rebuild ACL\n");
>> +			if (vsi)
>> +				ice_acl_del_all_fltrs(vsi);
>> +			ice_acl_rem_flows(hw);
>> +		}
>> +	}
>> +	mutex_unlock(&hw->fdir_fltr_lock);
> 
> [Severity: Medium]
> Can ice_rebuild() (or ice_prepare_for_reset()) lock hw->fdir_fltr_lock
> after ice_deinit_pf() has already destroyed it?
> 
> During ice_remove() and ice_devlink_reinit_down(), ice_deinit_pf() destroys
> pf->hw.fdir_fltr_lock before ice_deinit_dev() calls
> ice_service_task_stop(pf) to cancel and fence pf->serv_task:
> 
> CPU0                                  CPU1
> ice_remove() / ice_devlink_reinit_down()
>   ice_unload()
>                                       ice_service_task()
>                                         ice_reset_subtask()
>   ice_deinit_pf()
>     mutex_destroy(&hw->fdir_fltr_lock)
>                                           ice_rebuild()
>                                             mutex_lock(&hw->fdir_fltr_lock)
>                                               <-- locks destroyed mutex
>   ice_deinit_dev()
>     ice_service_task_stop()
> 
> Moving hw->fdir_fltr_lock init and destroy to ice_init_dev() and
> ice_deinit_dev() (after ice_service_task_stop()) would keep the mutex valid
> for the full lifetime of the service task.
> 
> [Severity: Medium]
> Is it necessary to unconditionally recreate and zero the ACL table here
> before netif_device_attach(), even when no ACL filters are configured or
> NETIF_F_NTUPLE is disabled?
> 
> ice_acl_create_hw() -> ice_acl_create_tbl() -> ice_acl_init_tbl() issues up
> to 3,072 synchronous AdminQ commands per PF (12,288 across a 4-PF or 8-PF
> NIC on device-wide resets), each spinning in ice_sq_done(). Running this
> before netif_device_attach(), link restoration, RDMA finalization, and LAG
> rebuild extends recovery downtime on every reset even when ACL is unused.
> 
> [ ... ]
> 
>> @@ -9394,6 +9545,17 @@ static int ice_setup_tc_mqprio_qdisc(struct net_device *netdev, void *type_data)
>>  				   ret);
>>  			return ret;
>>  		}
>> +
>> +		mutex_lock(&pf->hw.fdir_fltr_lock);
>> +		ret = ice_acl_has_fwd_fltr_beyond(&pf->hw,
>> +						  mqprio_qopt->qopt.offset[0] +
>> +						  mqprio_qopt->qopt.count[0]);
>> +		mutex_unlock(&pf->hw.fdir_fltr_lock);
>> +		if (ret) {
>> +			netdev_err(netdev, "ACL ntuple filters direct to queues outside TC0; delete them before configuring ADQ\n");
>> +			return -EBUSY;
>> +		}
>> +
>>  		memcpy(&vsi->mqprio_qopt, mqprio_qopt, sizeof(*mqprio_qopt));
>>  		set_bit(ICE_FLAG_TC_MQPRIO, pf->flags);
>>  		/* don't assume state of hw_tc_offload during driver load
> 
> [Severity: Medium]
> Does returning -EBUSY here leave vsi->ch_rss_size overwritten with the
> rejected configuration's value?
> 
> When replacing an already-active mqprio ADQ qdisc, __tc_modify_qdisc()
> invokes ice_setup_tc_mqprio_qdisc() for the new qdisc before grafting out
> the existing one. ice_validate_mqprio_qopt() writes vsi->ch_rss_size in
> place before ice_acl_has_fwd_fltr_beyond() runs, so a rejected replacement
> leaves the active ADQ qdisc running with a corrupted vsi->ch_rss_size that
> will misconfigure the main VSI's RSS LUT on the next PF reset or VSI
> rebuild. Checking ice_acl_has_fwd_fltr_beyond() before mutating
> vsi->ch_rss_size (or saving and restoring it on error) would preserve the
> active ADQ state.
> 

