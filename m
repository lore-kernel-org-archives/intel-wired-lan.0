Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E258E606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 17:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=j46Cs+Ou;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i5VpUora
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C67BB608F0;
	Tue, 22 Dec 2026 17:21:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iuHaN2LwtjwL; Tue, 22 Dec 2026 17:21:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E3C54608F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797960109;
	b=ZXE+AfcnLlXVv7pVbCFIr8TmyJw/dlwp5spj6uxMaXtD57Okr0hN2lo/BOq2GbIL8iDy
	 w8mVYfKsyNEuxwLq/jul/oSLe8FaoG3/LK8zuM2/nfc0W28PDY8HFo14ZUI/8xVdR4g88
	 7WH9lpWEAMQRoG0R0OrplhJ6rSBCqVYIxdwQ3me1U8E/Cgc+nqrBhCaX7damLUkulfvMg
	 lNjCDAvZlwKJmsbbxo2ioSfzUVkmNO88GdjjzjyoBpAhL7WlVqfQXv2wjSS0zDHX0crPz
	 grjLc+G94xGWAVyoTY1srYXMPEmvBXEgJ9m4pZzi9AxbX5xLpS68B9offQTmITC3ofQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797960109;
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
	bh=k2euvi7HH2+Zc98rdaNxL+ZV2DGJykVEakgQ8Yf8mRs=;
	b=nLy3AI8zLHM7pLCH+56pIPjVB4DLwumYkjGdSr99t2zWNB8XPRkqFyqjgHn/qEGXSr2X
	 0XZKkc4zugpa+Pr3G65Qaxo3dOV8RYWY3VrDMJZXjG1zN5Aj6Hb9T64s0rG4I/WXBpZ0K
	 PFlK7fiaLcasmZxz6SUMc0lC+Yg+rpXwRgqt+m7epKuH5UkR4o6L9+DgwyeSXAWObbiqK
	 5nHEqY4lGQ9eo/f7nUgTWEA89/mlsV01j/WCrJnn9daIrx1JLCxjhWlga5tHSJDtAi+x8
	 p0GphNTIpOgmetTcT/+QV4WXrVDfyN//YIWe+dYnOQpvrr19jd/X+2CjDVCwaFPC7zA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i5VpUora;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797960108;
	bh=k2euvi7HH2+Zc98rdaNxL+ZV2DGJykVEakgQ8Yf8mRs=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=j46Cs+OukcelOLhOQAxaY7nJBY4xycJKxjBKt1FvRzz3zQl/UGmj6i9ZQljObPAs8
	 WIwMZ+YgJSVDNvQuRFYQA48xUrxc2rH7qp5pVqnb2N44yrYfqCxC+aWvwjpGBOsbOw
	 gWP59aGYNhWxlo9xCTuHIENnugUjvV/pEyUbmIUw19HlkPSgMniH9thrYN2T04SSE2
	 cQAPo5RZjYGVMeE6pKR3s2in5J5XF5ATJM3aA6mm7b1YMSfqDg6WJWGm/XGMn9bJMq
	 ytsZDG1DfRsA0dW7MdB97Zczlh9X9OcXxtyhC0EFpgFkDJhPwdK5fOddhnelzVFKVD
	 rUpbv7Ds7dprQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E3C54608F3;
	Tue, 22 Dec 2026 17:21:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BAF3E9DF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:21:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AB12060A37
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:21:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YE55IxvDsi0W for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 17:21:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8790F608F0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.19
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=i5VpUora
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8790F608F0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797960107; x=1829496107;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=k2euvi7HH2+Zc98rdaNxL+ZV2DGJykVEakgQ8Yf8mRs=;
 b=i5VpUorarcGhq+flQwZGi6vAEcKS9eOBWFlYmY7W/xtJuvF965sjULlC
 9t/kK+MK/YCBsgkl1zeL2WVzPLJPpO7CxMPyzUWIwohJCdJrWlqbNSjud
 OYW5wCwQaYVCyp7HzRGH7jtTBmfX48tPbn7fpryRkGPoVPaD77iMiqHsT
 hVB4NIcmXkBxsknSFLhPVdmeRQBMJHq0JVSixWu9JJxzN+Z1fgXuk6KWl
 kkv3BQHP20JCWDqr807Xpz0zJIkkhiTAZe0Wx04n4FMN9rshPXBoojWpS
 f4gcEMwuZHmgjIcdQn/dpIt3aBu/dSFLH0m1CTNBHIeS2dAvvfD0/Jc6P Q==;
X-CSE-ConnectionGUID: 3jLFgbtESRqTRuo45Z6obQ==
X-CSE-MsgGUID: W4T7VZu0T2KhrlWR5YcwPg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7093232"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7093232"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:21:46 -0800
X-CSE-ConnectionGUID: W4R1un2GQ/au9G/cWRQ06A==
X-CSE-MsgGUID: 9o318B2oT967I/BJlFtG5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19805684"
Received: from mszycik-mobl1.ger.corp.intel.com (HELO [10.94.249.113])
 ([10.94.249.113])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:21:45 -0800
Message-ID: <ceba92ce-c9b7-4153-9d6b-16f0aadc0c55@linux.intel.com>
Date: Tue, 22 Dec 2026 18:21:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v7 10/13] ice: program ACL entry
To: sashiko-reviews@lists.linux.dev, intel-wired-lan@lists.osuosl.org
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
 <20261218140021.20529-11-marcin.szycik@linux.intel.com>
 <sashiko-outbox-277909@kernel.org>
Content-Language: en-US
From: Marcin Szycik <marcin.szycik@linux.intel.com>
In-Reply-To: <sashiko-outbox-277909@kernel.org>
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



On 18.12.2026 15:24, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] ice: stacked TCAM slice misaddressing in ice_acl_add_entry() and
>   helpers
> - [Low] ice: stale act_buf reuse and unzeroed trailing banks in
>   ice_acl_prog_act()
> - [Low] ice: ice_acl_fltr_overlaps_acl() scans fdir_list_head with zero
>   ACL rules
> --
> 
> commit f400d128572883689cf9e372ace8bebdd3908b9c
> Author: Real Valiquette <real.valiquette@intel.com>
> 
> ice: program ACL entry
> 
> This patch implements ACL entry programming, action updates, and removal,
> along with overlap checks against Flow Director rules and teardown on reset
> or unload.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c b/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c
>> index a8c1fd1e30561..5acd262a96d24 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_acl_ctrl.c
> 
> [ ... ]
> 
>> +	/* Determine number of cascaded TCAMs */
>> +	num_cscd = DIV_ROUND_UP(scen->width, ICE_AQC_ACL_KEY_WIDTH_BYTES);
>> +
>> +	entry_tcam = ICE_ACL_TBL_TCAM_IDX(scen->start);
>> +	idx = ICE_ACL_TBL_TCAM_ENTRY_IDX(scen->start + *entry_idx);
> 
> [Severity: Low]
> Does this misaddress stacked TCAM slices when scen->start + *entry_idx
> crosses ICE_AQC_ACL_TCAM_DEPTH?
> 
> ice_acl_set_scen_chnk_msk() advances tcam_idx by num_cscd whenever a
> scenario wraps past ICE_AQC_ACL_TCAM_DEPTH entries, whereas
> ice_acl_add_entry(), ice_acl_prog_act(), and ice_acl_rem_entry() all pin
> entry_tcam to ICE_ACL_TBL_TCAM_IDX(scen->start) while wrapping idx modulo
> ICE_AQC_ACL_TCAM_DEPTH.  For a stacked scenario, this would overwrite or
> invalidate rows in stack level 0 instead of programming the higher stack
> level and its action memory banks.
> 
> Advancing entry_tcam by ((ICE_ACL_TBL_TCAM_ENTRY_IDX(scen->start) +
> entry_idx) / ICE_AQC_ACL_TCAM_DEPTH) * num_cscd in all three helpers would
> match the stacked layout.

This cannot happen with the table this series creates.

The only ACL table and scenario are created by ice_acl_create_hw(): 3 TCAMs
wide, depth 512 or 256, one scenario per table. ice_acl_create_tbl() rejects
any FW allocation that is not exactly num_slices (3) TCAMs with last_entry <
512, so the table is one cascade row and no stacked level exists to misaddress.
The scenario window then satisfies start % 512 + num_entry <= 512, and with
entry_idx < num_entry enforced, entry_tcam = start / 512 and the in-row index
are correct for every valid entry.

Multi-level addressing can be added together with a future user that needs
scenarios deeper than one TCAM.

> [ ... ]
> 
>> +int ice_acl_prog_act(struct ice_hw *hw, struct ice_acl_scen *scen,
>> +		     struct ice_acl_act_entry *acts, u8 acts_cnt, u16 entry_idx)
>> +{
>> +	u8 entry_tcam, num_cscd, i, actx_idx = 0;
>> +	struct ice_aqc_actpair act_buf = {};
>> +	int err = 0;
>> +	u16 idx;
> 
> [ ... ]
> 
>> +	for_each_set_bit(i, scen->act_mem_bitmap, ICE_AQC_MAX_ACTION_MEMORIES) {
>> +		struct ice_acl_act_mem *mem = &hw->acl_tbl->act_mems[i];
>> +
>> +		if (actx_idx >= acts_cnt)
>> +			break;
>> +		if (mem->member_of_tcam >= entry_tcam &&
>> +		    mem->member_of_tcam < entry_tcam + num_cscd) {
>> +			memcpy(&act_buf.act[0], &acts[actx_idx],
>> +			       sizeof(struct ice_acl_act_entry));
>> +
>> +			if (++actx_idx < acts_cnt) {
>> +				memcpy(&act_buf.act[1], &acts[actx_idx],
>> +				       sizeof(struct ice_acl_act_entry));
>> +			}
>> +
>> +			err = ice_aq_program_actpair(hw, i, idx, &act_buf,
>> +						     NULL);
> 
> [Severity: Low]
> Can act_buf.act[1] leak a stale action from the previous bank into hardware
> when programming multiple action memory banks?
> 
> act_buf is zero-initialized only once before the loop.  If acts_cnt is an
> odd number greater than 2, the last bank overwrites act_buf.act[0] and
> leaves the prior iteration's act_buf.act[1] intact instead of writing a
> zeroed NOP action.

The multi-bank case is unreachable. ice_flow_acl_check_actions()
rejects acts_cnt > ICE_FLOW_ACL_MAX_NUM_ACT (2), and the only caller uses a
single action, so one call to ice_acl_prog_act() always fits in one action
pair. With acts_cnt <= 2 the loop programs the first matching bank and then
exits through actx_idx >= acts_cnt, so act_buf is never reused for a second
bank.

> Separately, on an in-place action update where acts_cnt shrinks to fewer
> action memory banks, breaking out of the loop at actx_idx >= acts_cnt
> leaves the trailing action memory banks holding their old actions in
> hardware instead of zeroing them.

act_buf is a zero-initialized local per call, so shrinking from 2 to 1 action
writes a NOP into act[1] of that bank. Other banks were never written for that
entry and were cleared at init or by ice_acl_rem_entry(), so no trailing bank
keeps an old action.

Multi-action-pair support is out of scope for this series; eventual patch(es)
that need to raise the limit will have to rework this loop anyway.

>> diff --git a/drivers/net/ethernet/intel/ice/ice_acl_main.c b/drivers/net/ethernet/intel/ice/ice_acl_main.c
>> index 7cf9723297c6a..005586c8dbf7f 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_acl_main.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_acl_main.c
> 
> [ ... ]
> 
>> +bool ice_acl_fltr_overlaps_acl(struct ice_hw *hw, struct ice_ntuple_fltr *input)
>> +{
>> +	struct ice_ntuple_fltr *rule;
>> +
>> +	list_for_each_entry(rule, &hw->fdir_list_head, fltr_node) {
>> +		if (!rule->acl_fltr || rule->fltr_id == input->fltr_id)
>> +			continue;
>> +
>> +		if (ice_acl_rules_overlap(rule, input))
>> +			return true;
>> +	}
>> +
>> +	return false;
>> +}
> 
> [Severity: Low]
> Can ice_acl_fltr_overlaps_acl() return early when
> !hw->acl_fltr_cnt[input->flow_type]?
> 
> ice_add_ntuple_ethtool() calls this on every Flow Director rule insertion
> while holding rtnl_lock and hw->fdir_fltr_lock.  Without an early check on
> hw->acl_fltr_cnt[input->flow_type], it walks the entire hw->fdir_list_head
> even when no ACL rules exist for that flow type (including all IPv6 and
> Ether flows), adding an extra full-list scan per rule during bulk loads.

Valid, it's a minor issue though: this is a privileged control path that
already does several O(N) walks per add, so I don't think it justifies a respin
on its own. I will include the early return if the series will have more
versions.

Marcin
