Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FCA606A33F
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 18:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=AGi3MNov;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DNxtBYsF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD9516087B;
	Tue, 22 Dec 2026 18:07:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dLbs0WLKiJDF; Tue, 22 Dec 2026 18:07:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8A5CE608F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797962836;
	b=UfTF0oHBdXW9/8nKQx/N6lcJiW7J+SMEsOCWPQ0tt5JirxQ6r35EXlkdKXXtDDR5HHtP
	 3lnK1bFz6Kozd0faE49DyHUO8GBl/qJvuZ5FlycMiIRrxNQWwXpEXvRFIQTSjoMZg4ecy
	 kZLRrQiK1l+6f41QM9JClcDoABzIHQktTXT1FikmtO+2yt0XGf6ex3y0YDJtKIcqkVV0D
	 3BIZ9+IR35619XlJ3K+a5qyjYu76tnIAp47/2uxzwCLJxdrEEoFG1P3Us9pMU8infLSbx
	 7fJJnibS1FO6yF0Um2K1raCB3+ylmfPRUjYgD1KaoajvVqraw7fq00Vv0i7YpT2QsPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797962836;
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
	bh=DeVBHVh+lfgFWcMUQFAa8HzLqlMzgfNsCF7x+YETEkk=;
	b=SYOC+g7r9qNna9dQYXYnn83O9t69yhO1Xfav7MTfuc/9tnHmeF1gCD/lPITmtsfvL3z2
	 KVmlI8km2gr7tkIYm3NiJ79eUuawF4zvYrqEG4OsM2yg/yZFdzsJDJNru8PnyFoKO+QBC
	 gfgX7ja9WWCkn5RHkNPyyPFZSwCMsh8O+vHOl13Vkvb+zHESQJXpxcJzdlDu0oo2ksEfp
	 17PUST9o1euk0a3zGs6HQinH5q+QrdoNpGUFoPtUYTgteWjGoaSnZGGVfmaLCcucO0yJr
	 /bhYNYXB4eXRtutrMM5JZ8HRWEZAQ/l3jlfWBF/MLcuaHeX8tpRo0qMK/oVR0DlyOrA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797962836;
	bh=DeVBHVh+lfgFWcMUQFAa8HzLqlMzgfNsCF7x+YETEkk=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AGi3MNovzLe9qqKgfroV6KylqWthYefzdAgDfNJn8TUUOnPIO9SBgHtHm2AYA0cOr
	 +NdjNhO7C4jTDt/Mf4dZXctQf0ssW+IYnv3nGbiW3bc0zAllRR8KzHgIsxnwkQ/M5r
	 ezZp53dLcr0TJyY+Ls2u7LG8s4FBJEX03in+yj/Acsgz6WTNxAaCJxeFS91k8o5XLa
	 bbAQy3LS5lDKoJJyMe8ak6Wndqn5/1M/Q10Ejg9vS5NLD0bBWjbPc//YfowOcAD7Io
	 DOl2wNoxWqHRDiaikilHQp1tc0YWFfm+xrhzN1p+VH/30VOB/ezCk4vy9mJG7BhTul
	 cKAWje1/L1Fow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8A5CE608F3;
	Tue, 22 Dec 2026 18:07:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A122E352
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 18:07:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9E6B9808D9
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 18:07:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H918dIrLRJBc for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 18:07:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1BC4180882
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=DNxtBYsF
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1BC4180882
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 18:07:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797962835; x=1829498835;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=DeVBHVh+lfgFWcMUQFAa8HzLqlMzgfNsCF7x+YETEkk=;
 b=DNxtBYsFpyA66AebGpx0iCdBPcy5vMMl2m/5RdJkJ7/abmGXHHmqgT3A
 pApaviigT21BbGL92SWclp/+75YVwP9my6K1DKL4ZoBjpYgguYq8E/psc
 m8S8uArl/SllXqzTaeJRA8hvoVeF86CeAbzx2oLghw9PKhIFgf20Vv7P/
 Flv59+mNmBRcEf3zoJlObIf5MRRaYOBZUmJdwaeDcUSqqwpYGnvtASm4F
 YSSKTePPhfk1WG0CWDO7osnVgl8ZXphMFVbavPieZzO+6AwUoRdRyBN1D
 YIxZlYbKGVK+KMaD6+9Ycr8DQAd6U1CjydCYU8DrD4jz16+jL/E1XM7PJ g==;
X-CSE-ConnectionGUID: 9sbiyhuFS4GQlb1lxo2xoA==
X-CSE-MsgGUID: bA8gHBqLRq6+sCSHhBIaAw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7083914"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7083914"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:07:14 -0800
X-CSE-ConnectionGUID: vMzAoVGsT0W3ZvMKdq+KTQ==
X-CSE-MsgGUID: Z3C4bqe1QJuJMdHJ07XkTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="10673853"
Received: from mszycik-mobl1.ger.corp.intel.com (HELO [10.94.249.113])
 ([10.94.249.113])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:07:12 -0800
Message-ID: <3da3a510-28aa-4993-abf2-3a4adf1c33a5@linux.intel.com>
Date: Tue, 22 Dec 2026 19:07:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v7 13/13] ice: use ACL for ntuple rules that
 conflict with FDir
To: sashiko-reviews@lists.linux.dev, intel-wired-lan@lists.osuosl.org
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
 <20261218140021.20529-14-marcin.szycik@linux.intel.com>
 <sashiko-outbox-277933@kernel.org>
Content-Language: en-US
From: Marcin Szycik <marcin.szycik@linux.intel.com>
In-Reply-To: <sashiko-outbox-277933@kernel.org>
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



On 18.12.2026 15:30, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Medium] ice: aRFS active filter counter underflow in
>   ice_arfs_del_flow_rules()
> - [Medium] ice: devm_kfree() inside arfs_lock in
>   ice_arfs_flush_fltrs_by_flow_type()
> - [Medium] ice: ice_set_channels() skips active filter check when FDir
>   is off
> - [Medium] ice: TOCTOU race between ice_fdir_has_input_set_conflict()
>   and aRFS sync
> - [Medium] ice: orphaned ACL profile seg blocks new input sets after
>   failed delete
> - [Medium] ice: synchronous aRFS flush stalls rtnl_lock() and
>   ice_service_task()
> --
> 
> commit 00641431f612af2efb74e9e97867007a7595e78e
> Author: Lukasz Czapnik <lukasz.czapnik@intel.com>
> 
> ice: use ACL for ntuple rules that conflict with FDir
> 
> This commit offloads full-mask IPv4 ntuple filters to the ACL block when
> their input set conflicts with Flow Director or when Flow Director is
> disabled.  It also suspends aRFS and flushes existing aRFS entries for a
> flow type while an ACL rule of that type is active.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_arfs.c b/drivers/net/ethernet/intel/ice/ice_arfs.c
>> index 2c7d211ab779b..12bff153d747e 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_arfs.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_arfs.c
>> @@ -118,17 +125,24 @@ ice_arfs_del_flow_rules(struct ice_vsi *vsi, struct hlist_head *del_list_head)
>>  
>>  		result = ice_fdir_write_fltr(vsi->back, &e->fltr_info, false,
>>  					     false);
>> -		if (!result)
>> -			ice_arfs_update_active_fltr_cntrs(vsi, e, false);
>> -		else
>> +		if (!result) {
>> +			if (e->fltr_state != ICE_ARFS_INACTIVE)
>> +				ice_arfs_update_active_fltr_cntrs(vsi, e,
>> +								  false);
>> +			e->in_hw = false;
>> +		} else {
>> +			failed++;
>>  			dev_dbg(dev, "Unable to delete aRFS entry, err %d fltr_state %d fltr_id %d flow_id %d Q %d\n",
>>  				result, e->fltr_state, e->fltr_info.fltr_id,
>>  				e->flow_id, e->fltr_info.q_index);
>> +		}
> 
> [Severity: Medium]
> Can this guard underflow the counters in vsi->arfs_fltr_cntrs below zero
> after a failed re-steer?
> 
> When ice_rx_flow_steer() re-steers an active entry, it sets fltr_state to
> ICE_ARFS_INACTIVE and decrements active_*_cnt while e->in_hw stays true.
> On the next sync, ice_arfs_update_flow_rules() eagerly sets fltr_state back
> to ICE_ARFS_ACTIVE before ice_arfs_add_flow_rules() runs.  If
> ice_fdir_write_fltr() fails there, active_*_cnt is not incremented, yet
> e->fltr_state is ICE_ARFS_ACTIVE and e->in_hw is still true.  When
> ice_arfs_flush_fltrs_by_flow_type() or flow expiration then deletes the old
> rule from hardware, the fltr_state check passes and decrements active_*_cnt
> a second time to -1.
> 
> Because ice_is_arfs_using_perfect_flow() checks atomic_read() > 0, it will
> return false while other aRFS rules remain in hardware, allowing ethtool
> ntuple rules to overwrite or remove the 4-tuple Flow Director profile under
> them.  Conversely, if deletion fails for a re-steered or failed-reprogram
> entry with e->in_hw set, the entry is freed while its old Flow Director rule
> stays in hardware with active_*_cnt at 0, leaving the input set unlocked.
> 
> Tracking whether the entry is currently counted in arfs_fltr_cntrs with a
> separate boolean (or updating the counter only when in_hw transitions) would
> keep the count in sync with hardware.

The accounting is not new. The kernel-doc part was already fixed in v7:
ice_arfs_flush_fltrs_by_flow_type() now says that a failed delete keeps the
active counter only for entries that are still counted.

Deriving the aRFS active counters from fltr_state, without checking whether
ice_fdir_write_fltr() succeeded, predates this series. At the base, an entry
left ACTIVE after a failed re-add is already decremented again when it expires
(ice_arfs_del_flow_rules(), ice_arfs_add_flow_rules(),
ice_arfs_update_flow_rules() and ice_rx_flow_steer() in ice_arfs.c). The flush
performs the same decrement as that expiry path, only earlier.

The only change this series makes to the rule is skipping the decrement for
INACTIVE entries, which prevents a double decrement for re-steered entries
(only the flush can put those on the delete list). Re-steered entries being
uncounted while their old rule is still in HW is the existing re-steer
accounting.

Making the counters follow HW presence (increment on !in_hw -> in_hw, decrement
on in_hw -> !in_hw, none on re-steer) would change the existing upstream
re-steer semantics and belongs in a separate fix.

> [ ... ]
> 
>> @@ -289,6 +312,100 @@ void ice_sync_arfs_fltrs(struct ice_pf *pf)
> 
> [ ... ]
> 
>> +	spin_lock_bh(&vsi->arfs_lock);
>> +	for (i = 0; i < ICE_MAX_ARFS_LIST; i++) {
>> +		struct ice_arfs_entry *e;
>> +		struct hlist_node *n;
>> +
>> +		hlist_for_each_entry_safe(e, n, &vsi->arfs_fltr_list[i],
>> +					  list_entry) {
>> +			if (e->fltr_info.flow_type != flow_type)
>> +				continue;
>> +
>> +			hlist_del(&e->list_entry);
>> +			if (e->in_hw)
>> +				hlist_add_head(&e->list_entry, &tmp_del_list);
>> +			else
>> +				devm_kfree(ice_pf_to_dev(vsi->back), e);
>> +		}
>> +	}
>> +	spin_unlock_bh(&vsi->arfs_lock);
> 
> [Severity: Medium]
> Should the devm_kfree() calls for !e->in_hw entries be moved outside
> vsi->arfs_lock?
> 
> Each aRFS entry is allocated via devm_kzalloc_obj() on the PF PCI device, so
> every devm_kfree() takes dev->devres_lock with IRQs disabled and linearly
> scans dev->devres_head.  Doing that across all 1024 buckets under one
> spin_lock_bh(&vsi->arfs_lock) hold becomes O(K * M) when many aRFS entries
> are pending or failed to program, stalling ice_rx_flow_steer() on all CPUs
> (even for other flow types) and contending on dev->devres_lock with
> ice_clean_ctrl_tx_irq().
> 
> Moving !e->in_hw entries onto a local hlist_head under vsi->arfs_lock and
> freeing them after spin_unlock_bh() avoids holding the spinlock across the
> devres scans.

Freeing with devm_kfree() under spin_lock_bh() is legal, and the work is
bounded by the number of tracked aRFS entries of a single flow type.

This is a one-shot, CAP_NET_ADMIN-only path: it runs only when the first ACL
rule of a tcp/udp flow type is added. While ACL rules of that type exist,
ice_rx_flow_steer() re-checks acl_fltr_cnt under arfs_lock and does not add
entries of that type, so the flush does not repeat. ice_clear_arfs() already
frees aRFS entries with devm_kfree() inside arfs_lock, so this is not a new
pattern, and devres_lock contention exists for every aRFS free, including those
outside arfs_lock.

> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
>> index dd2c5f851da75..c616a89367a8c 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
>> @@ -1527,6 +1527,149 @@ ice_set_fdir_vlan_seg(struct ice_flow_seg_info *seg,
> 
> [ ... ]
> 
>> +	/* FDir teardown frees fdir_seg under fdir_fltr_lock */
>> +	mutex_lock(&hw->fdir_fltr_lock);
>> +
>> +	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags)) {
>> +		*conflict = true;
>> +		goto unlock;
>> +	}
> 
> [Severity: Medium]
> With full-mask IPv4 filters now routed to ACL when ICE_FLAG_FD_ENA is clear,
> does ice_set_channels() still block channel changes while ACL filters are
> active?
> 
> drivers/net/ethernet/intel/ice/ice_ethtool.c:ice_set_channels() {
> 	...
> 	if (test_bit(ICE_FLAG_FD_ENA, pf->flags) &&
> 	    pf->hw.ntuple_active_fltr_cnt) {
> 		netdev_err(dev, "Cannot set channels when Flow Director filters are active\n");
> 		return -EOPNOTSUPP;
> 	}
> 	...
> }
> 
> When ICE_FLAG_FD_ENA is clear and ACL is enabled, ice_set_channels() skips
> the ntuple_active_fltr_cnt check and rebuilds the PF VSI via
> ice_vsi_recfg_qs().  Shrinking Rx queues then leaves live ACL TCAM entries
> steering matching packets to disabled queue indices, silently dropping them.

Invalid; this is the same point as in patch 11, and the argument is the same.
The ethtool core's ethtool_check_max_channel() runs before ->set_channels() on
both the ioctl and the netlink path and rejects Rx counts at or below the
highest ring_cookie of any ntuple rule. ice reports ACL rules, including those
routed by the new FD-disabled conflict path, through get_rxnfc with ring_cookie
= orig_q_index and no FD_ENA check, so a shrink below their target queue is
refused. The FD_ENA-gated check in ice_set_channels() predates the series and
is redundant with the core check. Only ADQ/mqprio bypasses the core check, and
that path has ice_acl_has_fwd_fltr_beyond().

> [ ... ]
> 
>> +	/* A profile with no ethtool FDir filters (fdir_fltr_cnt == 0) may
>> +	 * still be locked by aRFS perfect (4-tuple) filters, which keep their
>> +	 * own active counters separate from fdir_fltr_cnt.
>> +	 */
>> +	if (!old_seg || (hw->fdir_fltr_cnt[flow] == 0 &&
>> +			 !ice_is_arfs_using_perfect_flow(hw, flow)))
>> +		goto unlock;
>> +
>> +	/* Compare the test segment with the existing segment */
>> +	if (memcmp(old_seg, test_seg, sizeof(*test_seg)) != 0)
>> +		*conflict = true;
>> +
>> +unlock:
>> +	mutex_unlock(&hw->fdir_fltr_lock);
> 
> [Severity: Medium]
> Is there a TOCTOU race between this conflict check and ice_sync_arfs_fltrs()
> activating an aRFS flow?
> 
> ice_fdir_has_input_set_conflict() checks ice_is_arfs_using_perfect_flow()
> without holding pf->arfs_sync_lock and drops hw->fdir_fltr_lock before
> ice_add_ntuple_ethtool() commits to the Flow Director path:
> 
> CPU0                              CPU1
> ice_add_ntuple_ethtool()          ice_service_task()
>   ice_fdir_has_input_set_conflict()
>     lock(&hw->fdir_fltr_lock)
>     active_tcpv4_cnt == 0
>     unlock(&hw->fdir_fltr_lock)
>                                     ice_sync_arfs_fltrs()
>                                       lock(&pf->arfs_sync_lock)
>                                       ice_fdir_write_fltr(..., true, false)
>                                       active_tcpv4_cnt = 1
>                                       unlock(&pf->arfs_sync_lock)
>   lock(&hw->fdir_fltr_lock)
>   ice_cfg_fdir_xtrct_seq()
>     ice_fdir_set_hw_fltr_rule()
>       active_tcpv4_cnt > 0  <-- returns -EINVAL instead of ACL fallback
> 
> A rule that should have fallen back to ACL then fails with -EINVAL.
> Conversely, if CPU1 is mid-add before incrementing active_*_cnt,
> ice_fdir_set_hw_fltr_rule() can pass the check and call ice_fdir_rem_flow()
> while the 4-tuple aRFS entry is being written to hardware.
> 
> Dropping hw->fdir_fltr_lock here also leaves a window for a concurrent
> ice_unload() -> ice_deinit_fdir() to clear ICE_FLAG_FD_ENA before
> ice_add_ntuple_ethtool() re-acquires the lock, failing with -EOPNOTSUPP.

The failure is benign and retryable, and the same gap exists before this
series.

The FDir path re-checks aRFS in ice_fdir_set_hw_fltr_rule() and returns -EINVAL
with an explicit message before it removes or reprograms any profile, so losing
the race gives the pre-series error and leaves no state changed. ethtool adds
are serialized by rtnl, so the aRFS service task is the only concurrent actor;
a retry sees the active aRFS counter and routes the rule to ACL, and a stale
"conflict" result places the rule in ACL, which is also valid.

The window where a profile is replaced while the service task is writing an
aRFS entry exists in the FDir code before this series, because
ice_sync_arfs_fltrs() never serialized against FDir profile replacement. This
patch does not widen it; it replaces fewer profiles, as conflicting rules now
go to ACL. Closing it needs arfs_sync_lock held across the conflict check and
the add, against the established fdir_fltr_lock -> arfs_sync_lock order, and
belongs in a separate change.

If FD_ENA is cleared at decision time, the rule goes to ACL. If it is cleared
afterwards, that can only be teardown or reinit, which also tears down ACL, so
-EOPNOTSUPP is correct.
 
> [ ... ]
> 
>> @@ -2064,14 +2174,23 @@ __ice_ntuple_update_list_entry(struct ice_pf *pf, struct ice_ntuple_fltr *input,
>>  			if (!input || !input->acl_fltr) {
>>  				err = ice_del_acl_ethtool(hw, old_fltr);
>> -				if (err)
>> +				if (err && !input)
>>  					return err;
>> +				if (err && err != -ENOENT) {
>> +					dev_warn(ice_pf_to_dev(pf),
>> +						 "Failed to remove replaced ACL entry for location %d\n",
>> +						 fltr_idx);
>> +					acl_del_failed = true;
>> +				}
>>  			}
>>  		} else {
>>  			/* FD filter */
>> @@ -2086,16 +2205,18 @@ __ice_ntuple_update_list_entry(struct ice_pf *pf, struct ice_ntuple_fltr *input,
>> -		else if (old_fltr->acl_fltr &&
>> +		else if (old_fltr->acl_fltr && !acl_del_failed &&
>>  			 (!input || !input->acl_fltr) &&
>>  			 !hw->acl_fltr_cnt[old_fltr->flow_type])
>>  			ice_acl_rem_flow(hw, old_fltr->flow_type);
> 
> [Severity: Medium]
> Does skipping ice_acl_rem_flow() when acl_del_failed is set leave an
> orphaned hw_prof->seg that blocks later ACL input sets for that flow type?
> 
> When replacing the last ACL filter of a flow type with a Flow Director
> filter, a non-ENOENT error from ice_del_acl_ethtool() drops
> hw->acl_fltr_cnt[flow] to 0 and frees old_fltr while leaving
> hw->acl_prof[flow]->seg non-NULL.  Later, adding an ACL filter of that flow
> type with a different input set calls ice_acl_prof_add_ethtool(), which
> returns -EINVAL whenever hw_prof->seg is non-NULL and differs, without
> checking whether hw->acl_fltr_cnt[fltr_type] is zero to retry
> ice_acl_rem_flow().
> 
> All different-input-set ACL filters for that flow type then remain rejected
> (and stale entry removal is never retried) until NTUPLE is toggled, the
> device resets, or a filter with the old input set is added and deleted.

When an FDir rule replaces an ACL rule, the FDir rule is already programmed and
takes precedence. Failing the update on an ACL removal error would remove it
and leave neither rule enforced, so the driver keeps the FDir rule and warns;
this was a deliberate change.

The ACL profile is kept because it still tracks the stale entry, which may hold
its TCAM slot. Releasing the profile would retry the same removal through
ice_flow_rem_prof_sync() and, if that failed, keep the same seg anyway. The
state recovers without a reload: disabling NTUPLE or a reset removes it, adding
and then removing an ACL rule with the old input set retries the stale entry
and releases the profile, and an ACL rule at the same location sweeps the stale
entry.

It requires an AdminQ failure while removing an ACL entry, and adding retry
logic to ice_acl_prof_add_ethtool() for that rare path is not worth the
complexity. The bulk ACL teardown leaves the identical state in the same
situation.

> [ ... ]
> 
>> @@ -2108,7 +2229,21 @@ __ice_ntuple_update_list_entry(struct ice_pf *pf, struct ice_ntuple_fltr *input,
>>  	ice_fdir_list_add_fltr(hw, input);
>>  	/* update sb-filters count, specific to ring->channel */
>>  	ice_update_per_q_fltr(vsi, input->orig_q_index, true);
>> +	/* Checked after old_fltr's counters were dropped above: an in-place
>> +	 * update of the only ACL rule of this flow type briefly published a
>> +	 * zero count, during which aRFS may have added an entry.
>> +	 */
>> +	first_acl = input->acl_fltr && !hw->acl_fltr_cnt[input->flow_type];
>> +	/* Publish the count before flushing: from now on
>> +	 * ice_arfs_is_perfect_flow_set() blocks this flow type, and the
>> +	 * flush taking arfs_lock below orders this update before aRFS's
>> +	 * locked re-check in ice_rx_flow_steer(). Entries added before that
>> +	 * would otherwise keep overriding this ACL rule's queue action, so
>> +	 * flush them.
>> +	 */
>>  	ice_ntuple_update_cntrs(hw, input, true);
>> +	if (first_acl)
>> +		ice_arfs_flush_fltrs_by_flow_type(pf, input->flow_type);
>>  	return 0;
> 
> [Severity: Medium]
> Can this synchronous aRFS flush stall rtnl_lock() and ice_service_task() for
> seconds?
> 
> Because ice does not opt into netdev_need_ops_lock(), __dev_ethtool() holds
> global rtnl_lock() across ice_add_ntuple_ethtool() ->
> ice_acl_add_rule_ethtool() -> __ice_ntuple_update_list_entry() ->
> ice_arfs_flush_fltrs_by_flow_type().  This runs both when adding the first
> ACL rule of a flow type and on every in-place update of a sole ACL rule.
> 
> Inside ice_arfs_flush_fltrs_by_flow_type(), the caller waits on
> pf->arfs_sync_lock against ice_service_task() and then synchronously deletes
> up to 16384 in-hardware aRFS rules in ice_arfs_del_flow_rules().  Each rule
> uses two descriptors of the 256-descriptor control Tx ring and can sleep via
> msleep_interruptible(1) up to 10 times in ice_prgm_fdir_fltr() when the ring
> fills, on top of O(M) devm_kfree() scans for frag_pkt and the entry.
> 
> Under thousands of active aRFS flows, this stalls host-wide networking
> configuration on rtnl_lock() and blocks ice_service_task() on
> pf->arfs_sync_lock.

The flush runs only when the first ACL rule of a tcp/udp flow type is installed
(or the only one is replaced in place). While ACL rules of that type exist,
aRFS cannot add entries again, so this is a one-off cost of a CAP_NET_ADMIN
operation, not a recurring stall.

It has to be synchronous so that the ACL rule takes effect when ethtool
returns: an aRFS Flow Director queue action overrides an ACL forward-to-queue
action for the same packet, and deferring the HW delete would bring back
exactly that window. An asynchronous "unlink and let the service task delete"
variant was considered in an earlier revision; a mutex serializing the flush
with ice_sync_arfs_fltrs() (arfs_sync_lock) was chosen instead, which also
fixes a use-after-free on entries the service task was still programming.

The service task waits on arfs_sync_lock for about as long as one of its own
aRFS sync passes over the same number of entries, and ring-full waits happen
once per ~127 deletes while the hardware drains the descriptors.

Marcin
