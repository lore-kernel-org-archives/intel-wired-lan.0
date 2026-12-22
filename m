Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B696606A338
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 17:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=eKdWUn6N;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VEEvIfop
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 34E7E6087B;
	Tue, 22 Dec 2026 17:44:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qi7bNiLqfijO; Tue, 22 Dec 2026 17:44:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ADC27608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961462;
	b=Ykp1oPj8GwR7Gy/nygdRMCDUKkXtVgHUy74nanoFKcg100VujdA8LtjZQYLVW597ElOk
	 fCWrO8FS8reBhnDBQj/0FL/Oe2uainLrxAGtpZFGrBBlH1x+VxHr+v5evj0d+HSxMHd2Z
	 /bIVyRsCBQU+Uq70wTG9bwyOT1X3fTXOn0QThIuOfJVFSMnBpd71dMe0FoLOSB/sX4RK6
	 TPhoPIUTM1JR7adcYewK5ps3WEWWeQcygE77kACaNga6BW+mUFvJbxIrcaqA7tPnotT1+
	 p1y52gS585x8VWBYx1czTTTQiECEFEDXv8dM+SKmekq6kpe+A3D+VisCax0C/WD6Yyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961462;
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
	bh=joUXscV6ZgWsXCO/Bpd16cOBxPx4DDA52rMIT+oDnp4=;
	b=Qw4cEX5weBJE8lSlO8Ee+gnS//IQ0CXc27eF3Wae1ssFN81TLj8NDB7U7QbtWpCa6OII
	 3DDLsWi3g8eiZAc2T1hHPV/pHAOflHBBjaoIylxcbB38XIS5NDU46lUiGj33uuVh0SnXF
	 gArJDaJGSSA33zT3qmEgTwTclphGJmadR0Hrgm1IZ21sg+UDjtcHFTS3N/9Uuk4h/junv
	 ho7zP2SOVR9EnaZV1rOB0TzhpBWJzoZ5ioIvUNGWP95gKNaa0wFJqMwiWUdc5+Kd5yEmS
	 yrnvd82YpngX60ZX5aqfHcOeLmZ02eTJZ90IoXfmkb2igYkI2hu37jE+Uq/wBqW/ezw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VEEvIfop;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797961462;
	bh=joUXscV6ZgWsXCO/Bpd16cOBxPx4DDA52rMIT+oDnp4=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eKdWUn6Ngpyo+KmJhpdZ5Dr4LtfQ7JWobZQbzJD49KbtZMSSbZCg0JohTFggShT5K
	 2EmZ2MxRzebURYQ1D1majFmEzjkzOfyu/uSITju4YW+1TjHch6lUbB50mH41w7sDJv
	 G0nuSgR5dBT6z+PAGFSbS0rdhALDzjMWCrr59/vjwlgNGsQSxOwGPqWetW44fDCtVN
	 Q1wb+geiuEWL1wtLKoSZAyrILPvwHcBYfCIHtH8U//uOlLbA8Q3CuaYZtE2s0zGBPK
	 tYJs+b1iY1qbzCryTv+k5G8ox2O7vX+uIBiZnm/H0NHv2b7Iz5OG5Yu2TVVPrPdbWL
	 oqWlLaSVYMhBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ADC27608D2;
	Tue, 22 Dec 2026 17:44:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D26D105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:44:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F2CFD608D2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:44:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5EacTh-vj7pc for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 17:44:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD4DC6087B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.12
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=192.198.163.12;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=VEEvIfop
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DD4DC6087B
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797961460; x=1829497460;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=joUXscV6ZgWsXCO/Bpd16cOBxPx4DDA52rMIT+oDnp4=;
 b=VEEvIfoppj9sqfzYDNo+tpqMm/b0jeDPTCEQT3foQMkXEqpupJ3mgtGy
 GTFIT3Zz+m2WKG/I2TQ/wQtubjCupYFsbTItmrSZ2F715bBb3UehLF+dJ
 yMCUxb98vGgx6qK/XyY5OD2NE7/8UUhgMrGgxasQLiBTpWLA+fjzXuo/2
 1MMZ8IDqWBEzSIjx4GDZZsXofoiF5OZ/R0TSxoeFCFiyJilvXfzggTGq5
 UlSZlk554/N/UAbWs+TDkO+t70BF4/GouyrsOwk3ljobCwbAR3WSy8YdR
 nW1s1DoG7GPbI+ofgXCUGC64Xd7gIV+j7bW+uMiNY607HMaVc8Xdus7Xf Q==;
X-CSE-ConnectionGUID: bmH6UmFPTPCyUL3+6YNnCA==
X-CSE-MsgGUID: 7SVgZZLaRPe+LjUlV1txkA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6977616"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6977616"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:44:14 -0800
X-CSE-ConnectionGUID: 9Pb9iLFlTvquGUIfDjxrZA==
X-CSE-MsgGUID: DHc5h9QURdaIGOkY7NbiFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="18980628"
Received: from mszycik-mobl1.ger.corp.intel.com (HELO [10.94.249.113])
 ([10.94.249.113])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:44:13 -0800
Message-ID: <71cc8a5d-3599-4a91-8879-548d91067687@linux.intel.com>
Date: Tue, 22 Dec 2026 18:44:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v7 11/13] ice: add ACL reset recovery and NTUPLE
 feature toggle
To: sashiko-reviews@lists.linux.dev, intel-wired-lan@lists.osuosl.org
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
 <20261218140021.20529-12-marcin.szycik@linux.intel.com>
 <sashiko-outbox-277925@kernel.org>
Content-Language: en-US
From: Marcin Szycik <marcin.szycik@linux.intel.com>
In-Reply-To: <sashiko-outbox-277925@kernel.org>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 18.12.2026 15:28, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 9 potential
> issues to consider:
> - [Medium] ice: ice_set_channels() misses active ACL filters when FDir
>   is disabled
> - [Medium] ice: ACL-to-FDir error path in ice_add_ntuple_ethtool() leaks
>   FDir profile
> - [Medium] ice: probe-time ACL profile scan takes write change lock 128
>   times
> - [Medium] ice: ethtool rxnfc queries stall rtnl_lock() during ACL init
>   and rebuild
> - [Medium] ice: ice_rebuild() unconditionally zeroes ACL table before
>   netdev attach
> - [Medium] ice: hw->fdir_fltr_lock destroyed before service task stops
>   on teardown
> - [Low] ice: unlocked hw->ntuple_active_fltr_cnt read in ice_get_rxnfc()
> - [Low] ice: TOCTOU race on table size and acl_max_fltr in
>   ice_add_ntuple_ethtool()
> - [Low] ice: ice_acl_del_all_fltrs() does O(N^2) scan and redundant AQ
>   teardown
> --
> 
> commit 6c10702669706ac9dab053c48c189826c2c419d4
> Author: Marcin Szycik <marcin.szycik@linux.intel.com>
> 
> ice: add ACL reset recovery and NTUPLE feature toggle
> 
> This commit adds PF reset recovery for ACL tables, flow profiles, and
> filters, gates ACL offload on a new ICE_FLAG_ACL_ENA flag tied to
> NETIF_F_NTUPLE, and wires partial-mask ethtool ntuple filter dispatch to
> the ACL block.
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool.c b/drivers/net/ethernet/intel/ice/ice_ethtool.c
>> index eb9e39a4e6829..d9746849c51af 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
>> @@ -3131,8 +3131,9 @@ ice_get_rxnfc(struct net_device *netdev, struct ethtool_rxnfc *cmd,
>>  	switch (cmd->cmd) {
>>  	case ETHTOOL_GRXCLSRLCNT:
>>  		cmd->rule_cnt = hw->ntuple_active_fltr_cnt;
>> -		/* report max rule count */
>> -		cmd->data = ice_ntuple_get_max_fltr_cnt(hw);
>> +		mutex_lock(&hw->fdir_fltr_lock);
>> +		cmd->data = ice_ntuple_get_tbl_size(hw);
>> +		mutex_unlock(&hw->fdir_fltr_lock);
>>  		ret = 0;
>>  		break;
> 
> [Severity: Low]
> Should hw->ntuple_active_fltr_cnt also be read under hw->fdir_fltr_lock
> here?
> 
> ice_get_rxnfc() holds only rtnl_lock, while the service task updates
> hw->ntuple_active_fltr_cnt under hw->fdir_fltr_lock without rtnl_lock
> (for example in ice_rebuild() -> ice_acl_del_all_fltrs()).  Reading it
> before taking the mutex causes a data race and can return a torn snapshot
> with cmd->rule_cnt > cmd->data if an ACL rebuild failure clears the filters
> and resets hw->acl_max_fltr in between.

Preexisting, won't change. The unlocked read of ntuple_active_fltr_cnt in
GRXCLSRLCNT and a reset-path writer that does not hold rtnl
(ice_prepare_for_reset() -> ice_remove_q_channels() ->
ice_fdir_del_all_fltrs()) both exist before this series, so the race is
pre-existing and not made worse. This patch only adds writers of the same kind
on the same reset path; the one in ice_rebuild() runs while the netdev is
detached.

The worst case is a stale count in a single GRXCLSRLCNT reply. GRXCLSRLALL
takes fdir_fltr_lock and bounds-checks against rule_cnt itself, so nothing can
overflow. Fixing the read side belongs in a separate change.

> [Severity: Medium]
> Can taking hw->fdir_fltr_lock here stall global rtnl_lock() during ACL init
> and reset rebuild?
> 
> ice_get_rxnfc() runs under rtnl_lock() with no reset check, while
> ice_init_acl() (after ice_register_netdev()) and ice_rebuild() now hold
> hw->fdir_fltr_lock across ice_acl_create_hw() and filter replay.  That
> covers hundreds to thousands of synchronous AdminQ commands and firmware
> change-lock polling, so a concurrent ethtool -n query blocks unrelated
> host-wide control-plane operations until ACL setup finishes.

This is a latency issue only, not a deadlock.

fdir_fltr_lock is held across ACL table creation, replay and unwind on purpose:
it serializes them with the ethtool ACL add path, so the add path never sees a
half-built or freed table. During a reset the netdev is detached before
ice_prepare_for_reset() takes the lock and re-attached only after ice_rebuild()
releases it, so ethtool returns -ENODEV in that window and never waits on the
rebuild-time ACL init/replay. The probe-time window is one-off (~0.2s per
PF, mostly the already documented TCAM init). No holder of fdir_fltr_lock takes
rtnl, so the worst case is bounded latency.

ethtool -n already took this lock under rtnl before this series
(GRXCLSRLALL/GRXCLSRULE). GRXCLSRLCNT needs it now because the reported table
size depends on the filter list.

>> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
>> index efca955a4e5dc..dd2c5f851da75 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
> 
> [ ... ]
> 
>> @@ -1827,6 +1923,28 @@ static int ice_del_acl_ethtool(struct ice_hw *hw, struct ice_ntuple_fltr *fltr)
>>  					  ICE_FLOW_ENTRY_HANDLE_INVAL);
>>  }
>>  
>> +/**
>> + * ice_acl_del_all_fltrs - Delete all ACL filters from the filter list
>> + * @vsi: the VSI being changed
>> + *
>> + * This function needs to be called while holding hw->fdir_fltr_lock
>> + */
>> +void ice_acl_del_all_fltrs(struct ice_vsi *vsi)
>> +{
>> +	struct ice_ntuple_fltr *f_rule, *tmp;
>> +	struct ice_hw *hw = &vsi->back->hw;
>> +
>> +	list_for_each_entry_safe(f_rule, tmp, &hw->fdir_list_head, fltr_node) {
>> +		if (!f_rule->acl_fltr)
>> +			continue;
>> +
>> +		ice_del_acl_ethtool(hw, f_rule);
>> +		ice_ntuple_update_cntrs(hw, f_rule, false);
>> +		list_del(&f_rule->fltr_node);
>> +		kfree(f_rule);
>> +	}
>> +}
> 
> [Severity: Low]
> Does ice_acl_del_all_fltrs() need to remove each ACL entry individually in
> hardware before ice_acl_rem_flows() and ice_acl_destroy_tbl()?
> 
> For every ACL filter, ice_del_acl_ethtool() calls
> ice_flow_rem_entries_by_id(), which scans all ACL profiles and entries
> (O(N^2) overall) and issues four synchronous AdminQ commands per entry.
> In ice_deinit_acl(), ice_acl_destroy_tbl() immediately deallocates the
> entire table anyway; in recovery-mode ice_remove(), failing AdminQ calls
> leave entries marked acl_hw_stale on prof->entries so ice_acl_rem_flows()
> and ice_acl_destroy_tbl() retry them again.  Removing profiles first in
> ice_vsi_manage_acl() and ice_remove_q_channels() already drains
> prof->entries linearly in ice_flow_rem_prof_sync().

Not changing. ice_acl_del_all_fltrs() runs only on cold administrative paths:
unload, devlink reload, NTUPLE off and ADQ teardown. N is bounded by the ACL
scenario size (<= 256), so the O(N^2) SW lookup is negligible.

Removing the profiles first would not save AQ commands:
ice_flow_rem_prof_sync() removes the remaining entries through the same
ice_acl_rem_entry() path. On NTUPLE off and ADQ teardown the table stays
allocated, so invalidating each entry in HW is required. The commands are
redundant only on unload, where it is a one-time bounded cost. In recovery
mode, ice_flow_rem_prof_sync() stops at the first failing entry, so the
follow-up teardown adds only a few failed commands per profile; the best-effort
teardown is intentional and all SW state is freed afterwards.

> [ ... ]
> 
>> @@ -2253,13 +2455,31 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
>>  	if (fsp->flow_type & FLOW_MAC_EXT)
>>  		return -EINVAL;
>>  
>> -	max_location = ice_ntuple_get_max_fltr_cnt(hw);
>> +	mutex_lock(&hw->fdir_fltr_lock);
>> +	max_location = ice_ntuple_get_tbl_size(hw);
>> +	mutex_unlock(&hw->fdir_fltr_lock);
>>  	if (fsp->location >= max_location) {
>>  		dev_err(dev, "Failed to add filter. The number of ntuple filters or provided location exceed max %d.\n",
>>  			max_location);
>>  		return -ENOSPC;
>>  	}
>>  
>> +	/* ACL filter */
>> +	if (test_bit(ICE_FLAG_ACL_ENA, pf->flags) &&
>> +	    READ_ONCE(hw->acl_max_fltr) && ice_is_acl_filter(fsp)) {
>> +		/* The ACL programming path does not honor flex byte
>> +		 * (user-def) constraints. Routing a flex filter to ACL would
>> +		 * silently drop the flex match and offload a much broader
>> +		 * rule than requested, so reject it explicitly instead.
>> +		 */
>> +		if (userdata.flex_fltr) {
>> +			dev_err(dev, "Failed to add filter. Flex byte (user-def) filters cannot be offloaded to ACL.\n");
>> +			return -EOPNOTSUPP;
>> +		}
>> +
>> +		return ice_acl_add_rule_ethtool(vsi, cmd);
>> +	}
> 
> [Severity: Low]
> Is there a TOCTOU race after dropping hw->fdir_fltr_lock here before
> reacquiring it on the FDir or ACL add path?
> 
> When the interface is down and not in switchdev mode, ice_dis_vsi() skips
> rtnl_lock(), so a reset with a failed ACL rebuild can complete between
> releasing hw->fdir_fltr_lock here and reacquiring it later.  Because
> neither path rechecks fsp->location against ice_ntuple_get_tbl_size(hw)
> under the lock, an FDir rule can be accepted past the post-reset table
> size and inflate future table-size reports.
> 
> Also, if a reset starts before the unlocked READ_ONCE(hw->acl_max_fltr)
> check and ice_prepare_for_reset() zeroes hw->acl_max_fltr, a partial-mask
> rule falls through to the FDir path and returns -EOPNOTSUPP instead of
> -EBUSY.

The location bound is only a numeric ID limit: the location is the FDID or the
ACL flow-entry ID and is never used as an array index. Real capacity (free FDir
slots, free ACL TCAM entries, table existence) is enforced under fdir_fltr_lock
after the reset-in-progress recheck.

A stale bound can only be the pre-reset size, so an accepted location was valid
just before the reset. After a failed ACL rebuild the driver keeps any rule
placed above the FDir capacity and reports a table size that covers it; that is
by design (ice_ntuple_get_tbl_size()) and is the same state existing rules are
in after such a reset.

The unlocked acl_max_fltr read during a reset only selects which error a racing
request returns: the FDir path returns -EBUSY under the lock while the reset is
running, or -EOPNOTSUPP for the partial mask afterwards. Nothing is programmed
and no SW state changes, and a retry after the reset behaves normally.
Re-validating under the lock would only change the errno in a window that is
already safe.

So nothing to change IMO.

> [ ... ]
> 
>> @@ -2318,6 +2545,23 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
>>  	input->fdid_prio = ICE_FXD_FLTR_QW1_FDID_PRI_THREE;
>>  	input->comp_report = ICE_FXD_FLTR_QW0_COMP_REPORT_SW_FAIL;
>>  
>> +	/* Program the FDir rule before removing the ACL rule it replaces,
>> +	 * so that a failure leaves the ACL rule in place.
>> +	 */
>> +	if (old_fltr && old_fltr->acl_fltr) {
>> +		ret = ice_fdir_write_all_fltr(pf, input, true);
>> +		if (ret) {
>> +			ice_fdir_write_all_fltr(pf, input, false);
>> +			goto release_lock;
>> +		}
>> +
>> +		ret = ice_ntuple_update_list_entry(pf, input, fsp->location);
>> +		if (ret)
>> +			ice_fdir_write_all_fltr(pf, input, false);
>> +
>> +		goto release_lock;
>> +	}
> 
> [Severity: Medium]
> Does this error path leak the Flow Director profile configured earlier by
> ice_cfg_fdir_xtrct_seq()?
> 
> When hw->fdir_fltr_cnt[flow] is zero and a non-perfect FDir rule replaces
> an ACL rule, ice_cfg_fdir_xtrct_seq() removes the default 4-tuple perfect
> profile, installs the non-perfect profile, and clears the flow type in
> hw->fdir_perfect_fltr.  If ice_fdir_write_all_fltr() or
> ice_ntuple_update_list_entry() then fails, jumping straight to
> release_lock leaves that profile orphaned with zero active FDir filters
> and leaves aRFS returning -EOPNOTSUPP for that flow type.  Calling
> ice_fdir_do_rem_flow() when !hw->fdir_fltr_cnt[input->flow_type] would
> restore the default profile.

The missing profile rollback is not specific to the ACL-replacement branch:
every failure after ice_cfg_fdir_xtrct_seq() in ice_add_ntuple_ethtool() lacks
it before this series too (ice_ntuple_update_list_entry() failure, filter write
failure -> remove_sw_rule). The new branch uses the same unwind, and it
deliberately undoes the FDir filter entries and keeps the old ACL rule. The
locked reset recheck keeps a reset from triggering it here, so what remains are
transient write/AQ failures.

The state recovers on the next add/delete of that flow type, an ntuple toggle
or a reset. Restoring the default input set on every failure is a separate
unwind fix for the whole function, outside this series.

> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethernet/intel/ice/ice_flow.c
>> index 42cdeefac934c..715d05c004c23 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_flow.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_flow.c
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
> Can this loop contend on the device-wide change lock 128 times per PF on
> every probe and devlink reload, or stall for over two minutes on a
> persistent timeout?
> 
> ice_acl_create_hw() calls ice_flow_acl_reset_pf_profs() unconditionally at
> probe before ice_acl_create_tbl() while holding devl_lock and
> hw->fdir_fltr_lock, even on devices without ACL support.  Each iteration
> takes ICE_CHANGE_LOCK_RES_ID for write in ice_flow_acl_reset_prof_assoc()
> before querying the profile, and ice_acquire_res() busy-waits with
> mdelay(10) for up to 1000 ms under contention.  Because
> ice_flow_acl_reset_prof_id() ignores all errors and the loop only breaks
> on hw->reset_ongoing, a persistent change-lock or AdminQ timeout repeats
> that 1-second busy-wait 128 times.
> 
> Doing an unlocked ice_aq_query_acl_prof() pre-check to skip clean profiles
> and aborting the loop on persistent or unsupported-opcode errors would
> avoid both the cross-PF contention and the stall.

The full scan is needed at probe: there is no record of which ACL profile IDs a
previous driver instance (possible unclean unload) left associated with this
PF. The rebuild path already scans only the IDs recorded in acl_hw_prof_assoc.

Measured on hardware, the full scan takes about 66 ms, once per probe or
reload. Acquisition polls only while FW reports a current owner, and sibling
PFs hold the lock only for one short per-ID sequence, so 1s per ID is a bound,
not typical behavior. With a dead AdminQ and no reset signalled, the rest of
probe stalls on AQ timeouts anyway, and a device-wide reset sets
hw->reset_ongoing, which stops the scan.

Aborting on any error would be wrong: a contended lock timeout would skip the
remaining IDs and leave stale slots behind for sibling PFs. Unsupported opcodes
fail immediately.

> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
>> index 2170e4a6bfa2d..00a3420bb3c55 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> 
> [ ... ]
> 
>> @@ -3973,6 +3995,9 @@ static void ice_set_pf_caps(struct ice_pf *pf)
>>  				       func_caps->fd_fltr_best_effort);
>>  	}
>>  
>> +	/* ACL is always initially available */
>> +	set_bit(ICE_FLAG_ACL_ENA, pf->flags);
>> +
>>  	clear_bit(ICE_FLAG_PTP_SUPPORTED, pf->flags);
>>  	if (func_caps->common_cap.ieee_1588)
>>  		set_bit(ICE_FLAG_PTP_SUPPORTED, pf->flags);
> 
> [Severity: Medium]
> When ICE_FLAG_ACL_ENA is set on a PF where ICE_FLAG_FD_ENA is clear, does
> ice_set_channels() still block channel shrinking while ACL filters are
> active?
> 
> ice_add_ntuple_ethtool() now allows programming ACL filters when only
> ICE_FLAG_ACL_ENA is set, but ice_set_channels() still gates its check on
> ICE_FLAG_FD_ENA:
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
> If ethtool -L shrinks vsi->num_rxq below an active ACL rule's
> orig_q_index, both the live TCAM entry and subsequent ice_acl_replay_fltrs()
> replays continue steering matching traffic to a disabled or non-existent
> Rx queue.

Invalid. Before it calls set_channels(), the ethtool core runs
ethtool_check_max_channel() on both the ioctl and the netlink path. It rejects
any Rx channel count at or below the highest ring_cookie of the installed
ntuple rules.

ice reports ACL rules through get_rxnfc with no FD_ENA check. They are on the
shared ntuple list, counted in ntuple_active_fltr_cnt, and reported with
ring_cookie = orig_q_index, which is the same index the ACL DST_Q action
programs and replays. So "ethtool -L" cannot shrink below an ACL rule's target
queue even with FD disabled. The FD_ENA-gated check in ice_set_channels()
predates the series and is redundant with the core check. Only ADQ/mqprio
bypasses the core check, and that path has the explicit
ice_acl_has_fwd_fltr_beyond() guard.

> [ ... ]
> 
>> @@ -8005,6 +8114,46 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
>>  		ice_rebuild_arfs(pf);
>>  	}
>>  
>> +	mutex_lock(&hw->fdir_fltr_lock);
>> +	if (hw->acl_prof) {
> 
> [Severity: Medium]
> Can ice_rebuild() (and ice_prepare_for_reset()) acquire hw->fdir_fltr_lock
> after ice_deinit_pf() has already destroyed it during teardown?
> 
> On PCI remove and devlink driver_reinit, ice_deinit_pf() destroys
> hw->fdir_fltr_lock before ice_deinit_dev() calls ice_service_task_stop()
> to cancel an in-flight service task:
> 
> CPU0                              CPU1 (ice_service_task)
> ice_remove() /
> ice_devlink_reinit_down()
>   ice_unload()
>   ice_deinit_pf()
>     mutex_destroy(&hw->fdir_fltr_lock)
>                                   ice_reset_subtask()
>                                     ice_rebuild()
>                                       mutex_lock(&hw->fdir_fltr_lock)
>                                         <-- use of destroyed mutex
>   ice_deinit_dev()
>     ice_service_task_stop()
> 
> Moving hw->fdir_fltr_lock initialization and destruction to
> ice_init_dev()/ice_deinit_dev() (after ice_service_task_stop()) would
> keep the mutex valid for the full lifetime of the service task.

The window is pre-existing. The window between ice_deinit_pf() and
ice_deinit_dev() in ice_remove() and ice_devlink_reinit_down() exists at the
base: ice_prepare_for_reset() already locks pf->vfs.table_lock unconditionally,
and ice_deinit_pf() destroys it at the same point. The VSI rebuild path uses
avail_q_mutex, and ice_deinit() frees the VSIs before that.

The new fdir_fltr_lock acquisitions come later in the same reset sequence.
Without CONFIG_DEBUG_MUTEXES, mutex_destroy() is a no-op and the memory stays
valid until the service task is stopped; with it, the earlier vfs.table_lock
use already trips the check. Before the series, fdir_fltr_lock was destroyed
even earlier (ice_deinit_fdir() from ice_unload()).

Moving just this lock would not close the window for the other locks and VSIs.
The proper fix is to stop the service task before teardown, as a separate
change.

> [ ... ]
> 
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
>> +
>>  	if (vsi && vsi->netdev)
>>  		netif_device_attach(vsi->netdev);
> 
> [Severity: Medium]
> Does ice_rebuild() need to recreate and zero the entire ACL table before
> netif_device_attach() even when no ACL filters exist or NTUPLE is
> disabled?
> 
> ice_acl_create_hw() -> ice_acl_create_tbl() -> ice_acl_init_tbl()
> synchronously issues 1,024 to 2,048 AdminQ commands per PF (up to 8,192
> across a 4-PF or 8-PF NIC on a device-wide reset), each polling in
> ice_sq_done().  Running this unconditionally before netif_device_attach(),
> link restoration, RDMA finalization, and LAG rebuild extends reset
> downtime even when ACL is unused.

Each TCAM/action-pair row has to be invalidated individually: firmware hands
these device-wide rows out again across PF (re)allocations without zeroing
them, and there is no bulk AQ opcode. The "ice: initialize ACL table" commit
message documents the cost, including that it applies to reset.

Rebuilding while ntuple is off is intentional (see the comment in
ice_rebuild()): enabling NTUPLE does not create a table, so skipping the
rebuild would leave ACL unusable after re-enabling it. Also, NTUPLE is on by
default. The table is created eagerly, as at probe, so it is ready for the
first rule, including the FDir-conflict fallback; creating it on demand would
move the AQ sweep into ethtool/rtnl context and add a new failure path. The
replay is placed before netif_device_attach(), as for Flow Director, so traffic
does not run without the configured rules after a reset. The effect is extra
reset-path latency only, with no impact on correctness.

Marcin
