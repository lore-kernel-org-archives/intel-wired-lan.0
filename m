Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0DF606A339
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 12:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=QdutoXF+;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DHMNx/y/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 34B8181F05;
	Thu, 17 Dec 2026 12:32:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C2n2WcvszBN9; Thu, 17 Dec 2026 12:32:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2542B81F16
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510735;
	b=RuAb0YvtWpCKuHSsUcfmPfAq22iqJfGvfjZzVRKVyB22Uqc9ORlZu4Z3ztqt4gNl4G8F
	 X+8fi5W7K7/TUCfz5Qj/nmHouKHtDcXqNJeIWOWBvdLcmBnDlXK+2JRIhilWxmoLwtPsi
	 lko8eTlzGt2x/h+EerZW7Xffn4BblnpHTC2VtWzwM0tMbmyiR3NIo1ABCCi25kCuF+7Es
	 hyceiD5NlpxD3jVOVPqibKPrv9h6S8yIYGuJNILnFPcFsiU/6UZgMlEYtIfu8+3rZqLBt
	 uQXC5UPq2oTkyGQLsCGi3PodgowkWPGaS4wSBNB93MaR2boNfYQ8CvsXWEZVqPUhldw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510735;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qG1tRWIJbTn1VZlliD07t18z2egZxolsGMcp+7ECfQY=;
	b=aC7r5foBunWuA6aOJk5V2rsGNOBFWawNCeuCwQ8vBwp+2jjV1SV9j2c1nWBytQFQVR9z
	 6AyvrC3Vi8hqDrGFo8s+vxqLgRv1Oagnzfdrl/Vt7LqfhMmjwiXb4xPXTAZjE2aZW8BDY
	 361++9rXcm2pVIb8ckrRHVSXxeip6VSwrNQdjF3xOreRJbXpgWvjkXp7j4Vb9c/fqEggB
	 ibr/dgRqb8yrSKA5h7HsBtvBdjf7Q6Lnaceh6d0CdB0zgj3ZdoUo9dHm7S/kWjt1epTpc
	 82y9HZ0yfKClPJyYXMt+vxlb7JoklgmApno4HEKSijnrZOWZMW6TDujoCb/mubg56Yw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797510735;
	bh=qG1tRWIJbTn1VZlliD07t18z2egZxolsGMcp+7ECfQY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QdutoXF+aCX75mmzWBmMmC4/vk1BBr9mwlVWE6Lq6zPclDU7X/Z9sLeokXICTD749
	 XjKDF8vAQY0FML1+Rx/8+P86V78YlSjwfgYX2OLkDdOtsJfKx9kAZMSBCs3aq/89we
	 w60Lo21z1Cn454dXflLAxfRZKRMEbjckQNCgQBy0I2Cok2SdfiUwWSXnJmrUYFvozN
	 QWbDwX30NGeR9aEN/ruLWpdf94FBJVaU0x/wQ3HUYwxffdxAr9WBi/MH22QiXE8/o1
	 vg87qcQuvQ1Y2v3bCgr41M2UlyRecX51k5gfdc9C/4H/hddP0cFno0WEkZYga8m0dH
	 wnr52c266hbdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2542B81F16;
	Thu, 17 Dec 2026 12:32:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A542D7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 12:32:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 706F440C66
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 12:32:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aOaoSZh-DaVU for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 12:32:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5878E40722
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=198.175.65.14
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.14;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=DHMNx/y/
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5878E40722
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 12:32:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797510730; x=1829046730;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=qG1tRWIJbTn1VZlliD07t18z2egZxolsGMcp+7ECfQY=;
 b=DHMNx/y/unjyb9ngEJRXomWg7IYRFJqjq6aNc2eJwht3DxkdZSCt6BRB
 Yi516Yv4p/eBxElblIE7NX9hqum6lRGl/ZvOJ8gj3KO6FaVAzFd2YtPZ+
 I8n5EYXe+zwRTNGEBYJZ1b/0KZgYirUviZ3U715++QHAfEjVKb8Mz6FrQ
 1N9JNyQf/uNM/VgSeWxMos0gQ8SgkveIoZGqp4wsh131SLOafWvk1kSLw
 nR82/LfkVAgZcWq0DLgg/umphDmBiTF47oWSTmoauVcuoKddQS8CIEDXu
 r7dj6obs7BZ3Fd7lX12XQ3qYYCK+mpOyfv2j35urkKzVOdPobGQpNN9eZ w==;
X-CSE-ConnectionGUID: jk6zp/CTRf2MYsVXiGoxlQ==
X-CSE-MsgGUID: ygTSS43lQCyq4Nm4+qmGpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6569659"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6569659"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:32:09 -0800
X-CSE-ConnectionGUID: P3IdNvT/QheRxiRxlFh/IQ==
X-CSE-MsgGUID: ExRZqVTeQUCwxLi0iCA+Hg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19401583"
Received: from mszycik-desk.igk.intel.com (HELO [10.217.160.251])
 ([10.217.160.251])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:32:07 -0800
Message-ID: <61a83a1e-49de-476a-b429-4483462e8f8f@linux.intel.com>
Date: Thu, 17 Dec 2026 13:32:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v6 00/13] ice: Add ACL support
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
Content-Language: en-US
From: Marcin Szycik <marcin.szycik@linux.intel.com>
In-Reply-To: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Re: sashiko-bot@kernel.org - there are still some issues that look worth
fixing in this series (patches 1 & 11), so I'll send v7.
I'll try to keep the changes minimal to not generate too many NEW issues
for sashiko to find...

Marcin

On 15/12/2026 20:15, Marcin Szycik wrote:
> E8xx hardware provides a Ternary Classifier block for implementing
> functions such as ACL (Access Control List). In this series it's simply
> referred to as "ACL".
> 
> Implement ACL filtering. This expands support of network flow
> classification rules for the ethtool ntuple command. ACL filtering
> allows for an ip or port field's optional mask to be specified.
> 
> Example filters:
>   ethtool -N eth0 flow-type tcp4 dst-port 8880 m 0x00ff action 10
>   ethtool -N eth0 flow-type tcp4 src-ip 192.168.0.55 m 0.0.0.255 \
>           action -1
> 
> This is a resurrection of an old series from 2020 [1] with several
> improvements, but the fundamental logic unchanged. v1 was almost pulled
> in, but ultimately it was decided to drop it [7] because of unresolved
> issues. One issue was too many defensive NULL checks. Second issue is
> about inconsistency when using multiple input sets. Both are addressed
> in this patchset.
> 
> More about the second issue:
> 
>>From [8]:
>> I would argue that you need to have some sort of logic that basically
>> checks to see if you are going to hit the input set issue and falls
>> back and applies the ACL rules. Otherwise you are significantly
>> hampering the usefulness of this filter type. It doesn't make sense
>> that dropping a field will cause a rule to fail to be added, but
>> masking a single bit in some field will make it valid. It would make
>> it a nightmare to use from the user point of view as the rules come
>> across as arbitrary.
> 
> Flow Director (FD) has a hardware limitation where all filters for the
> same packet type must use identical input sets. Previously, attempting
> to add the second filter would fail.
> 
> Patch 13 adds automatic fallback to ACL block when FD cannot accommodate
> a filter due to input set conflicts, which resolves this inconsistency.
> ACL only supports IPv4 flow types (tcp4, udp4, sctp4, ip4), so the
> fallback is limited to those; other flow types keep the previous
> behavior.
> 
> ACL does not implement ethtool rule ordering by location, so ACL and FD
> rules of the same flow type can coexist only if no packet could match
> both. A new ACL rule that could match the same packet as an existing ACL
> or FD rule of its flow type is rejected, and so is a new FD rule that
> could match the same packet as an existing ACL rule, rather than being
> silently resolved in an arbitrary order. The check compares field
> values only and does not cover tunneled packets. It also does not
> consider flow-type ether FD rules, which match IPv4 packets as well and
> take precedence over an ACL forward-to-queue action.
> 
> ACL rules cannot direct traffic to a queue owned by an ADQ channel, and
> ADQ channel mode cannot be enabled while an ACL rule directs to a queue
> outside TC0.
> 
> aRFS programs its own FD filters, and an aRFS FD queue action overrides
> an ACL forward-to-queue action for the same packet. To keep ACL rules
> effective, aRFS is suspended for a flow type for as long as an ACL
> ntuple rule of that flow type exists, and the existing aRFS filters of
> that flow type are flushed (best effort) when the first such rule is
> added.
> 
> Patches 1-3 fix pre-existing Flow Director/aRFS bugs found while working on
> this series. The series would make these issues worse.
> 
> [1] https://lore.kernel.org/intel-wired-lan/20200914153720.48498-1-anthony.l.nguyen@intel.com
> [7] https://lore.kernel.org/netdev/7192efe4d27c93148b3205e65f37203c89170316.camel@intel.com/#t
> [8] https://lore.kernel.org/netdev/CAKgT0Ucxd5-gvEwWAdbL04ER2o++RX_oekUV3E0rYquEgFKj1w@mail.gmail.com
> ---
> v6:
> Series:
> * Address review of v5. All changes are a result of automated review (sashiko).
>   In addition to [9], multiple iterations of local sashiko review were
>   preemptively ran and many issues addressed. Reading the full changelog
>   not recommended for carbon-based lifeforms.
> * Add patches 1-3, fixing minor pre-existing Flow Director/aRFS bugs found
>   while working on this series (previously part of patches 10 and 13).
> * Drop v5 patches 1 and 2, already merged:
>   * "ice: rename shared Flow Director functions and structs"
>   * "ice: remove unused ICE_FD_FLUSH_REQ from PF state"
>   The remaining patches are renumbered: v5 patch N is now patch N+1.
>   Patch numbers in the v5 changelog below refer to the v5 numbering.
> * Drop Reviewed-by and Tested-by tags from all patches with functional
>   changes since v5 (all except patches 7 and 12), as they no longer
>   reflect the reviewed/tested code
> Patch 1:
> * New patch, split out of patch 10
> * Also update the perfect-filter state only once the input set is
>   accepted, so a rule rejected because aRFS uses its flow type no
>   longer disables aRFS either
> Patch 2:
> * New patch, split out of patch 13
> Patch 3:
> * New patch, split out of patch 13
> Patch 4:
> * ice_acl_create_tbl():
>   * sanity-check the TCAM/entry range returned by FW before using it
>   * fix initialization of the available-chunk bitmap: only mark the
>     allocated entry window in each TCAM from first_tcam to last_tcam,
>     instead of a contiguous range that also covered chunks belonging to
>     other PFs
>   * reject num_dep_tbls > ICE_AQC_MAX_CONCURRENT_ACL_TBL
>   * always clamp entry_act_pairs to ICE_AQC_TBL_MAX_ACTION_PAIRS, not
>     only when it was raised to the minimum
>   * write normalized width/depth back to params and document that
> * ice_acl_destroy_tbl(): zero-initialize the AQ response buffer
> * Fix incorrect/misplaced comments: stale buf_size mention, ACL scenario
>   update/query opcodes are indirect, chnk_msk bit description
> * ice_init_acl(): publish hw->acl_tbl only after the table (including
>   the TCAM/action-pair invalidation sweep) is fully initialized
> * ice_acl_create_hw(): fix the per-PF TCAM-slice sizing check to compare
>   the actual number of slices needed against ICE_AQC_ACL_SLICES, instead
>   of overcommitting when num_funcs is small
> * Document that invalidating every TCAM entry/action pair individually
>   on (re)allocation is necessary, not an oversight: no bulk AQ opcode
>   exists for it, and TCAM/action-memory rows are a device-wide resource
>   that firmware does not guarantee comes back zeroed (~0.2s per PF)
> * Drop a redundant dev_err() in ice_init_features(); ACL is optional and
>   its init failure is non-fatal to load. The specific failure reasons
>   are logged by the ACL setup functions (patch 5 adds the missing ones)
> * Move ice_deinit_acl() out of ice_deinit_features(); call it
>   unconditionally, once, right after ice_unregister_netdev() in both
>   ice_load()'s error unwind and ice_unload(). ACL state is reachable
>   from ethtool/ndo_set_features under rtnl, so it must only be freed
>   once the netdev is fully unregistered. This also covers a PF that
>   entered Safe Mode after ACL was initialized
> * Correct the ice_acl_create_tbl() kernel-doc: the function creates a
>   single fixed-size table and rejects a second create with -EEXIST;
>   there is no grow/resize path
> * ice_acl_create_tbl(): log ice_acl_init_tbl() failure with dev_err()
>   instead of ice_debug() (off by default), matching the "non-fatal,
>   logged by the setup function" claim above
> * ice_acl_create_tbl(): fill unused alloc_ids with
>   ICE_AQC_CONCURR_ID_INVALID on the non-concurrent path too (the only
>   path currently exercised)
> * Drop the unused rng_chk_idx field from struct ice_acl_scen (range
>   checkers are not supported yet)
> * ice_aq_alloc_acl_tbl(): bound act_pairs_per_entry by
>   ICE_AQC_TBL_MAX_ACTION_PAIRS (per-entry limit) instead of
>   ICE_AQC_MAX_ACTION_MEMORIES
> * Fix the struct ice_acl_scen start/end comments: they hold device-wide
>   TCAM entry indices, not offsets relative to the table
> * ice_acl_destroy_tbl(): make it best effort (void), continue on
>   AdminQ errors and always free the SW table state, so a failed teardown
>   (e.g. after a device-wide reset invalidated the FW IDs) neither leaks
>   hw->acl_tbl nor makes a later ice_acl_create_tbl() fail with -EEXIST.
>   This moves the best-effort change from patch 11 to where the function
>   is introduced
> * ice_acl_create_tbl(): also reject a FW-returned entry window that is
>   not aligned to 64-entry chunks, since the available-chunk bitmap is
>   built at chunk granularity
> * Fix the ICE_ACL_TBL_TCAM_IDX() and struct ice_acl_tbl
>   first_entry/last_entry comments: the macro takes a device-wide entry
>   index, and the entry range is a row window repeated in every TCAM of
>   the table
> * Commit message: reword the ACL init timing note and say that the
>   per-entry invalidation latency applies to probe/reload now and to
>   reset once reset recovery is added later in the series
> * ice_acl_create_hw(): add ICE_ACL_NUM_TCAMS and use it for the key
>   width and the slice-count check; rewrite the table layout comment
> Patch 5:
> * ice_acl_alloc_partition():
>   * reset the contiguous-chunk counter when starting a new alignment
>     pass
>   * don't abort the search with -EINVAL on row underflow; end the pass
>     and report no space found instead
> * ice_acl_destroy_tbl(): zero-initialize the scenario buffer
> * ice_ntuple_get_max_fltr_cnt(): only add ACL capacity when the ACL
>   table exists
> * Kernel-doc/comment fixes: ice_aq_dealloc_acl_scen() @scen_id,
>   ice_acl_tbl_calc_end_idx() worked example, inverted @commit
>   description of ice_acl_commit_partition()
> * ice_acl_destroy_scen(): remove the scenario's ACL flow profiles under
>   hw->fl_profs_locks[ICE_BLK_ACL]
> * ice_acl_commit_partition(): rename the `commit` parameter to `release`
>   to match what it actually does
> * ice_ntuple_get_max_fltr_cnt(): stop recomputing the NORMAL-priority
>   divider logic, fixing a 2x-overstated ACL capacity report. The actual
>   NORMAL-priority range of the scenario is cached in a new
>   hw->acl_max_fltr (set in ice_acl_create_hw(), cleared on table
>   teardown) instead of dereferencing hw->acl_tbl->scens from an unlocked
>   ethtool reader, which could race with table teardown
> * Fix the wrong "struct sw_recipe" comment on ice_flow_prof's cfg.scen,
>   and drop the unused cfg.data member
> * Use kzalloc_obj()/kfree() for struct ice_acl_scen, matching the parent
>   ice_acl_tbl's allocator, instead of devm_kzalloc()/devm_kfree(); drop
>   a dead store to scen->start
> * ice_acl_alloc_partition()/ice_acl_create_scen()/ice_acl_create_hw():
>   log the previously silent -ENOSPC/-EINVAL/scenario creation failures
> * Drop the packet-direction byte from the ACL scenario (touches patches
>   4, 5, 6 and 9): byte 0 of the byte selection base is not guaranteed to carry
>   the packet direction - only the profile ID (byte 30) and range checker result
>   (byte 31) are fixed. v5 always left the byte masked, so this doesn't change
>   behaviour. The scenario now has 1 free byte
> * ice_acl_create_scen(): don't compute the unused scenario range-checker
>   byte index
> * ice_acl_fill_tcam_select()/ice_acl_create_scen(): fix the off-by-one
>   byte selection layout comment, limit match_width to the 30 bytes the
>   byte selection base can actually encode (was 80), drop the resulting
>   dead code, and fix the stale @match_width kernel-doc
> * ice_acl_destroy_scen(): always clean up scenario SW state, even when
>   AdminQ teardown calls fail, and let ice_acl_destroy_tbl() continue
>   past scenario AQ failures (moved here from patch 11)
> * Commit message: describe the ACL capacity added to the reported
>   ntuple maximum and location bound, and the ACL filter bookkeeping
>   (counters, FDir replay/removal skip, ice_acl_rem_flows()); drop the
>   no-op FLOW_EXT masking in ice_acl_rem_flows()
> * Commit message: say that ACL rules can only be added once the ethtool
>   dispatch to ACL is added later in this series, instead of once "ACL
>   entry programming is wired up"
> * ice_acl_destroy_tbl(): clear tcam_select in the pre-free scenario
>   update, matching the AQ buffer format for unused TCAMs
> Patch 6:
> * Don't wire ACL rule dispatch in ice_add_ntuple_ethtool() (and
>   ice_is_acl_filter()) yet - moved to patch 11. Before ACL entries are
>   programmed, ACL rules were reported as successfully added while not
>   being functional, and leaked memory on teardown
> * ice_flow_acl_def_entry_frmt(): use u64 for the field match bitmap to
>   avoid truncation on 32-bit
> * Fix stale comment in ice_acl_prof_add_ethtool() and
>   ice_flow_xtract_pkt_flags() kernel-doc
> * ice_acl_prof_add_ethtool(): guard against a NULL hw->acl_prof (return
>   -EOPNOTSUPP), so a stale hw->acl_tbl surviving a Safe Mode transition
>   can't cause a NULL-pointer dereference
> * Fix @perfect_fltr kernel-doc wording ("only set on success" -> "only
>   valid on success") in ice_set_fdir_ip4_usr_seg()/
>   ice_set_fdir_ip6_usr_seg()
> * ice_flow_acl_def_entry_frmt(): use bitmap_from_u64() instead of
>   casting the u64 field match bitmap to unsigned long *, fixing 32-bit
>   big-endian case
> * ice_del_ntuple_ethtool(): reword its reset-time dev_err() to "ntuple
>   filters" to match ice_add_ntuple_ethtool(); refactor
>   ice_ethtool_ntuple.c accordingly
> * Commit message: say the extraction sequence is only written to
>   hardware once a flow using the profile is added (patches 9/10), not at
>   profile creation
> * ice_acl_prof_add_ethtool(): fix use-after-free/double-free of hw_prof
>   when it was reused from hw->acl_prof and profile creation failed
>   (moved here from patch 11, the fix now lands in the patch that
>   introduced the code)
> * Drop the unused ICE_FLOW_ACT_CNTR_PKT/_BYTES/_PKT_BYTES enum values
> * ICE_AQC_ACL_PROF_BYTE_SEL_START_IDX: reword the comment - byte 0 of
>   the byte selection base is not packet direction (see patch 5)
> * Commit message: wording fix - ice_add_prof() allocates the ACL profile
>   ID from firmware (not in software); document the ntuple helper
>   split, the relaxed FD/ACL gate in ice_{add,del}_ntuple_ethtool() and
>   the input-set configuration being moved after the location check
> * Fix ice_acl_add_rule_ethtool() kernel-doc: @cmd only describes a rule
>   to add (there is no delete path)
> * ice_flow_acl_def_entry_frmt(): reject ACL profiles with RANGE fields
>   with -EOPNOTSUPP instead of building unused range checker config; drop
>   the now-unused ice_acl_rng_data/ice_aqc_acl_profile_ranges structs and
>   ICE_AQC_ACL_PROF_RANGES_NUM_CFG (range checker support will be sent
>   separately)
> * ice_init_acl(): allocate hw->acl_prof with devm_kzalloc_objs()
>   instead of devm_kcalloc()
> * Reword the ACL packet flags extraction comment in
>   ice_flow_create_xtrct_seq() (and the matching struct
>   ice_flow_prof_params field comment): the word is not part of the ACL
>   key, and no packet-direction match is needed, as ACL rules do not
>   apply to transmitted packets
> * ice_flow_acl_def_entry_frmt(): limit the ACL entry to the 28 data
>   bytes the widest scenario can hold (was 29, and the comment said 30)
> * Commit message: ice_acl_add_rule_ethtool() is first called from
>   ice_add_ntuple_ethtool() in "ice: add ACL reset recovery and NTUPLE
>   feature toggle", not in "ice: program ACL entry"
> Patch 8:
> * Add ice_fdir_free_sw_fltrs() to free the SW ntuple filter list
>   without touching HW; filters left over in Safe Mode are freed by the
>   ice_unload()/ice_load() backstop
> * ice_fdir_free_sw_fltrs(): hold hw->fdir_fltr_lock and clear
>   ICE_FLAG_FD_ENA while freeing the list, instead of leaving the flag
>   set during the sweep
> * ice_add_ntuple_ethtool(): re-check ICE_FLAG_FD_ENA under
>   hw->fdir_fltr_lock right after taking the lock (in addition to the
>   existing cheap unlocked check), closing a window where a late add
>   could out-race the teardown sweep and leak
> * Initialize/destroy hw->fdir_fltr_lock in ice_init_pf()/ice_deinit_pf(), moved
>   here from ice_init_fdir()/ice_deinit_fdir(), so it is always valid for
>   callers outside of FDir, such as the ACL rebuild path
> * ice_remove(): also call ice_fdir_free_sw_fltrs() in the recovery-mode
>   early-return branch, to avoid leaking plainly-allocated ntuple filters
>   that devres previously freed automatically
> * ice_fdir_free_sw_fltrs(): fix kernel-doc - it takes hw->fdir_fltr_lock
>   itself, the caller must not hold it
> * ice_remove(): track fdir_fltr_lock's lifetime explicitly with a new
>   ICE_FLAG_FDIR_LOCK_INITED flag, set/cleared alongside mutex_init()/
>   mutex_destroy() in ice_init_pf()/ice_deinit_pf(), instead of inferring
>   it from hw->port_info, which can stay non-NULL across a failed devlink
>   reload after the lock was already destroyed
> * ice_add_ntuple_ethtool(): run the capacity/duplicate-location check
>   after the locked ICE_FLAG_FD_ENA re-check, closing the
>   unlocked-list-walk race with the teardown free
> * Commit message: list the four functional changes (lock relocation,
>   ICE_FLAG_FDIR_LOCK_INITED, recovery-mode free, FD_ENA re-check)
> * Add a teardown backstop (ice_load() error unwind and ice_unload(),
>   after ice_deinit_acl()) so a filter added via a racing ntuple
>   re-enable during unload/load unwind cannot leak (devres no longer
>   covers these allocations after the kzalloc_obj() switch)
> * ice_fdir_free_sw_fltrs(): drop each freed filter from the ntuple
>   filter counters, so acl_fltr_cnt[]/fdir_fltr_cnt[]/
>   ntuple_active_fltr_cnt do not go stale across a SW-only teardown
> * ice_remove(): also call ice_deinit_acl() in the recovery-mode
>   early-return branch, so the ACL table/scenario/profile state of a PF
>   that entered recovery mode after a normal load is not leaked
> * ice_unload(): guard the ice_fdir_free_sw_fltrs() call with
>   ICE_FLAG_FDIR_LOCK_INITED, to avoid locking an already-destroyed
>   mutex after a failed devlink reinit
> * Commit message: also describe the ice_unload()/ice_load() unwind
>   backstop free, the ICE_FLAG_FDIR_LOCK_INITED guard on all teardown
>   sites, and the move of the capacity check under hw->fdir_fltr_lock
> * Drop the Safe Mode ice_fdir_free_sw_fltrs() call in
>   ice_deinit_features(). The ice_unload() backstop after
>   ice_deinit_acl() already frees those filters, so ACL filters are now
>   removed by ice_deinit_acl() in Safe Mode too, not dropped from SW
>   while still in HW
> * Commit message: state that the FD_ENA re-check only prevents the
>   leak; the pre-existing race of ice_cfg_fdir_xtrct_seq() with FDir
>   teardown needs a separate change
> Patch 9:
> * ice_ntuple_set_input_set(): strip both FLOW_EXT and FLOW_MAC_EXT from
>   the flow type for ACL (previously only FLOW_MAC_EXT was stripped for
>   ACL)
> * ice_acl_comp_rules(): compare values only under their masks, so rules
>   differing only in don't-care bits are detected as duplicates
> * ice_flow_acl_set_xtrct_seq(), ice_flow_acl_disassoc_scen(): serialize
>   the query-modify-program sequence with the device-wide change lock, as
>   the ACL profile table is device-wide
> * ice_flow_add_entry(): keep hw->fl_profs_locks[blk] held across the
>   ACL-specific ice_flow_acl_frmt_entry()/ice_flow_acl_add_scen_entry()
>   calls instead of dropping it beforehand, closing a UAF window against
>   a concurrent reset/unload freeing the profile/scenario
> * ice_acl_add_rule_ethtool(): program the ADQ-independent orig_q_index
>   instead of the channel-relative q_index/fltr_id queue index, so ACL
>   forward-to-queue actions steer to the right queue when ADQ is active
> * ice_flow_acl_disassoc_scen(): don't write this PF's scenario slot
>   unconditionally when it was never associated with the profile -
>   writing ICE_ACL_INVALID_SCEN into an otherwise all-0 "unconfigured"
>   profile made it misreport as in use
> * Rename ice_prgm_acl_prof_xtrct()/ice_query_acl_prof() to
>   ice_aq_prgm_acl_prof_xtrct()/ice_aq_query_acl_prof()
> * ice_flow_acl_set_xtrct_seq(), ice_flow_acl_frmt_entry(): use
>   bitmap_from_u64() instead of casting seg->match (u64) to unsigned long
>   * for for_each_set_bit(), fixing the same 32-bit big-endian issue
>   as ice_flow_acl_def_entry_frmt() (patch 6)
> * Commit message: describe ice_flow_add_entry()'s new acts/acts_cnt
>   parameters, the widened hw->fl_profs_locks[blk] scope,
>   ice_fdir_is_dup_fltr() skipping ACL filters, the exported
>   ice_ntuple_set_input_set() and its new block argument, and that HW
>   programming is completed in patch 10
> * ice_flow_acl_set_xtrct_seq(): ACL HW profile IDs are dedicated per
>   PF, so always (re)program the extraction sequence and invalidate all
>   other PFs' scenario slots, instead of trusting a (possibly stale)
>   scenario slot of another PF
> * Drop the ACL counter actions, range checker and raw-field formatting code
>   (and related AQ commands/structs): no action in the series requests a
>   counter, no ACL field requests a range match, and raw/flex fields are
>   rejected for ACL, so none of it was reachable. It will be sent separately
>   together with its users if needed
> * Commit message: fix the description of ice_ntuple_set_input_set()'s
>   flow_type mask and IPv6 spec change
> * ice_flow_acl_frmt_entry(): reject seg->raws[] (raw fields) explicitly
>   instead of silently mis-formatting them (unreachable today; raw-field
>   support will be sent separately). RANGE fields are already rejected
>   earlier, at profile creation (patch 6)
> * Drop the unused ICE_FLG_PKT_DIR and the never-allocated
>   ice_flow_entry::range_buf; rename ice_aq_prgm_acl_prof_xtrct() to
>   ice_aq_program_acl_prof_xtrct(), matching the other ice_aq_program_*
>   ACL wrappers
> * Rename the new MDID enum members to the ICE_RX_MDID_ prefix for
>   consistency; relocate the PKT_DROP action value define
> * ice_flow_acl_frmt_entry(): drop the dead cfg.scen NULL guard; the
>   state it describes cannot occur this early, and an earlier unchecked
>   use already exists on the same call path (a proper check is added in
>   patch 11)
> * ice_flow_acl_set_xtrct_seq(): drop the now-unreachable RANGE branch,
>   and the 0x0C1E/0x0C22 opcode comment lines (range checker support will
>   be sent separately)
> * ice_flow_rem_prof(): restore the ACL scenario association if removing
>   a profile fails after it was already disassociated, so a later rule
>   that reuses the profile does not silently fail to match
> * Comments: describe ACL HW profile IDs consistently as dedicated per PF
>   in a device-wide profile table with per-PF scenario slots, instead of
>   calling the extraction state "shared across PFs"
> * ice_acl_add_rule_ethtool(): reject forward-to-queue rules whose queue
>   belongs to an ADQ channel VSI with -EOPNOTSUPP. The ACL queue action
>   is relative to the main VSI, and steering main VSI traffic into a
>   channel's queue stalled that queue for the channel's own traffic
>   (Flow Director retargets such rules to the channel VSI instead). Describe it
>   in the commit message
> * Reword the comment above ice_acl_set_act_fwd_queue(): the ACL RX_DST_Q
>   action is relative to the main VSI
> Patch 10:
> * ice_acl_add_rule_ethtool():
>   * reject a rule that overlaps an existing ACL rule of the same flow
>     type, since ACL doesn't honor ethtool rule ordering by location
>   * fix error path of in-place update - don't remove the pre-existing
>     entry when the update fails
> * ice_ntuple_update_list_entry():
>   * remove the old ACL HW entry when it's replaced by an FDir filter at
>     the same location
>   * remove the ACL profile when the last ACL filter of a flow type is
>     deleted, using new ice_acl_rem_flow(). The ice_fdir_rem_flow() call
>     added in v5 was a no-op for ACL
> * ice_flow_rem_prof_sync(): propagate entry removal failure, don't free
>   a profile that still has linked entries
> * ice_acl_add_entry():
>   * program action memory before the cascaded TCAM entry becomes live
>   * release the scenario entry index even when the rollback
>     invalidation fails: nothing tracks it after a failed add, so keeping
>     it would leak the slot without removing a possibly stale HW entry,
>     and the next add overwrites it
> * ice_flow_acl_add_scen_entry_sync(): when changing the action of an
>   existing entry, update exist->acts only after HW accepted the new
>   actions. This replaces the v5 "free exist->acts on failure" approach -
>   exist now keeps describing what HW executes
> * ice_flow_acl_find_scen_entry_cond(): don't compare actions of
>   different count (out-of-bounds read)
> * ice_acl_prof_aq_send(): remove dead opcode branch
> * Kernel-doc/comment fixes: ice_flow_find_entry() return value, inverted
>   entry_bitmap polarity comment
> * Hold hw->fdir_fltr_lock across the whole find/add/update/remove
>   sequence in ice_acl_add_rule_ethtool(), and around the
>   ice_clear_hw_tbls() call in ice_prepare_for_reset(), so a reset cannot
>   free ACL flow entry handles while the ethtool path still holds them
> * Add ice_flow_free_prof_entries(), used by ice_free_flow_profs() so ACL
>   flow entries' SW state is freed even when ice_acl_rem_entry() fails
>   (AQ unavailable during CORER/GLOBR/EMPR, or scen == NULL after
>   disassoc)
> * ice_acl_add_rule_ethtool(): reject rules carrying FLOW_EXT VLAN masks,
>   since the ACL key does not include VLAN fields and would otherwise
>   silently match all VLANs
> * ice_acl_is_dup_fltr(): drop the !rule->acl_fltr skip so it checks all
>   rules in fdir_list_head; add a matching ACL-overlap check next to
>   ice_fdir_is_dup_fltr() in ice_add_ntuple_ethtool()'s FD path, under
>   fdir_fltr_lock, so the ACL fallback correctly rejects rules
>   overlapping a live FD rule of the same flow type
> * ice_flow_acl_disassoc_scen(): also reset the profile's shared range
>   checker/extraction state here, under the same change lock, instead of
>   separately and unlocked, closing a race against a sibling PF's
>   ice_flow_acl_set_xtrct_seq()
> * ice_flow_rem_prof_sync(): initialize status, so the `if (status)`
>   check after dropping entries_lock can't read an uninitialized value
> * ice_ntuple_update_list_entry(): also call ice_acl_rem_flow() for the
>   old flow type when an ACL filter at a given location is replaced by an
>   ACL filter of a *different* flow type and the old flow type's filter
>   count has dropped to zero
> * ice_ntuple_update_list_entry(): add lockdep_assert_held() and a
>   kernel-doc note now that it is exported with a second (ACL) caller
> * ice_flow_acl_add_scen_entry_sync(): reword a comment to not name the
>   not-yet-existing ice_dealloc_flow_entry() helper (added in patch 12)
> * Drop the ACL VSI context setup (ice_set_acl_vsi_ctx(), default
>   profile-miss/table-miss counter indices) and the related patch 4
>   defines: the defaults have no observable effect on hardware operation
>   and the driver does not need any ACL default action
> * ice_init_acl(): hold hw->fdir_fltr_lock across table/scenario
>   creation, the profile reset and the error unwind, so a concurrent
>   ethtool ACL add can't see a half-initialized or about-to-be-freed
>   table
> * Drop the now-dead ice_flow_acl_free_act_cntr() calls, the range
>   checker reconfiguration in ice_flow_acl_add_scen_entry_sync() and
>   ice_query_acl_prof_ranges() (see patch 9)
> * Commit message: document that overlapping ACL/FD rules of the same
>   flow type are rejected in both directions, and that ACL rules with
>   VLAN masks are rejected with -EOPNOTSUPP
> * ice_acl_add_rule_ethtool(): fix a use-after-free/double free of the
>   cached old ACL entry handle when a rule at a location is replaced with
>   one of a different flow type (the old flow type's last filter
>   triggered ice_acl_rem_flow(), freeing the entry/profile the deferred
>   removal then reused); the old profile is now released only after the
>   stale entry has been removed
> * ice_acl_add_rule_ethtool(): don't fail the SW filter list update on a
>   pending reset after an in-place ACL action change was already written
>   to HW, so HW and the filter list can't diverge
> * ice_acl_add_rule_ethtool(): fix the comment describing what happens
>   when removing the replaced (old) ACL entry fails
> * ice_acl_add_rule_ethtool(): log a dev_info() when an ACL rule is
>   rejected for duplicating/overlapping an existing filter, matching the
>   FD-side message
> * Drop the unused ice_prog_acl_prof_ranges() AdminQ wrapper, the
>   0x0C1E/0x0C22 opcodes, the zeroed range checker reset in
>   ice_flow_acl_disassoc_scen() and the two kfree(range_buf) calls
>   orphaned by patch 9's range_buf removal (this series never programs a
>   non-zero range config). ice_flow_acl_disassoc_scen() now only resets
>   the shared extraction sequence state
> * Commit message: describe the reset/unload teardown of ACL entries, the
>   new fdir_fltr_lock usage, ice_flow_rem_prof_sync()'s error propagation
>   change and ice_flow_acl_disassoc_scen()'s shared extraction state
>   reset
> * ice_add_ntuple_ethtool(): don't skip the Flow Director capacity check
>   when the rule replaces an ACL rule at the same location, since
>   removing the ACL rule frees no FDir slot
> * ice_acl_add_rule_ethtool()/ice_del_acl_ethtool(): if removing the old
>   ACL entry of a location failed, the leftover entry with the same ID
>   could no longer be found (lookup always returned the newer one); add
>   ice_flow_rem_entries_by_id() so every stale entry of a location/ID is
>   removed on the next update or delete
> * ice_acl_rem_entry(): invalidate the action pairs before the TCAM
>   rows, and fix stale comments describing the old ACL replace flow
> * ice_flow_rem_entry_sync(): flag an ACL flow entry whose HW removal
>   failed part-way, and have ice_flow_acl_find_scen_entry_cond() skip
>   flagged entries, so re-adding the same rule programs a fresh entry
>   instead of reusing a partially invalidated one
> * ice_flow_rem_entries_by_id(): return -ENOENT only if nothing matched.
>   Don't fail the removal of a location's live entry because a stale
>   duplicate left by an earlier failed replace failed removal again; such
>   entries stay tracked for a later retry. Otherwise return the first
>   removal error
> * ice_acl_rem_entry(): correct the comment: zeroed action pairs are a
>   NOP (the packet takes the normal Rx path), not a drop
> * ice_remove(): in the recovery-mode branch, also SW-free the ACL flow
>   profiles after ice_deinit_acl(), so that flow entries whose AdminQ
>   removal was rejected do not leak their kmalloc'd key/action buffers
> * ACL rule dispatch in ice_add_ntuple_ethtool() (and
>   ice_is_acl_filter(), flex-byte rejection, ice.rst partial-mask text)
>   moved to patch 11; ACL rules are accepted only together with reset
>   recovery and the NTUPLE toggle (in patch 10 alone they did not survive
>   a reset and ignored `ntuple off`)
> * ice_acl_rules_overlap(): kernel-doc no longer claims a complete
>   overlap test; flow-type ether Flow Director filters, which also match
>   IPv4 packets, are not considered
> * Commit message: drop a stale statement about 'm'-mask ACL offload
> * Move the pre-existing aRFS fix (program the FDir input set only after
>   all rejection checks) out to the new patch 1
> Patch 11:
> * Free ACL ntuple filters on driver unload (ice_deinit_acl()) and on
>   queue-channel removal (ice_remove_q_channels())
> * Add the ACL rule dispatch in ice_add_ntuple_ethtool(), together with
>   ice_is_acl_filter() (moved from patch 10, originally from patch 6),
>   only taken when ICE_FLAG_ACL_ENA is set and the ACL table exists
> * ice_rebuild():
>   * rebuild ACL HW state whenever ACL was successfully initialized
>     (hw->acl_prof), not based on ICE_FLAG_ACL_ENA. Skips rebuild when
>     ACL init failed, and rebuilds the table even if ntuple is currently
>     disabled, so that re-enabling it later works
>   * hold fdir_fltr_lock while replaying ACL flows and filters
>   * propagate ACL replay errors (ice_acl_replay_flows() and
>     ice_acl_replay_fltrs() now return int)
> * Add ice_flow_acl_reset_pf_profs(), used by ice_acl_create_hw() instead
>   of blindly resetting all ACL HW profiles. Only this PF's scenario slot
>   is cleared, the extraction sequence is reset only if no PF's scenario
>   slot is set in the profile, and the sequence is done under the
>   device-wide change lock. Also fixes misattributed error reporting in
>   the old loop
> * ice_acl_replay_flows(): drop the profile seg of a flow type that
>   failed to replay, and skip its filters in ice_acl_replay_fltrs()
> * ice_acl_replay_flows(): remove no-op FLOW_EXT mask
> * ice_acl_replay_fltrs(): fix kernel-doc comment opener
> * Hold hw->fdir_fltr_lock across ice_rebuild()'s ACL
>   destroy/create/replay block, and across ice_acl_prof_add_ethtool()/
>   ice_acl_add_rule_ethtool()'s reader side, so a reset cannot free
>   acl_tbl/scenarios/profile segs under an in-flight ntuple add
> * ice_remove_q_channels() and ice_rebuild()'s ACL failure branch: also
>   call ice_acl_rem_flows() after deleting all ACL filters, so stale
>   per-flow-type ACL profiles don't block a later input-set change; make
>   ice_acl_rem_flow() tolerate ice_flow_rem_prof()'s -ENOENT (profile
>   already gone, e.g. cleared by reset and not replayed)
> * Add ice_acl_free_tbl_sw(), a SW-only ACL teardown helper, called from
>   ice_prepare_for_reset() for non-PFR (device-wide) resets before FW
>   state is wiped, instead of calling the real ice_acl_destroy_tbl()/AQ
>   teardown from inside ice_rebuild() with stale pre-reset IDs. The real
>   ice_acl_destroy_tbl() path is kept for PFR, where IDs are still valid
> * ice_flow_acl_reset_pf_profs(): don't write a PF's scenario slot
>   unconditionally when clearing it; skip when the profile was never
>   associated with this PF, matching the ice_flow_acl_disassoc_scen() fix
>   in patch 9
> * Add ice_flow_acl_reset_pf_profs_in_use() and a new full_prof_scan
>   parameter to ice_acl_create_hw(): at rebuild (full_prof_scan ==
>   false), only scan the HW profile IDs actually associated by this PF
>   (see the acl_hw_prof_assoc bullet below), instead of unconditionally
>   scanning all ICE_ACL_MAX_PROF IDs via ice_flow_acl_reset_pf_profs().
>   The probe-time caller passes full_prof_scan == true and keeps the full scan,
>   as no SW bookkeeping exists yet at that point
> * ice_acl_replay_fltrs(): print f_rule->fltr_id (u32) with %u instead of
>   %d
> * Document "Caller must hold hw->fdir_fltr_lock." and add
>   lockdep_assert_held() to ice_acl_replay_fltrs() and
>   ice_acl_replay_flows(), matching ice_acl_del_all_fltrs()
> * ice_init_pf(): remove a stray duplicate
>   mutex_init(&hw->fdir_fltr_lock) call, left over from before the lock's
>   initialization was moved to patch 8
> * ice_flow_acl_reset_pf_profs_in_use(): fix passing SW flow profile
>   handles (hw->acl_prof[]) where HW ACL profile IDs were expected. Track
>   the HW profile IDs associated by this PF in a new
>   hw->acl_hw_prof_assoc bitmap, set in ice_flow_acl_set_xtrct_seq() and
>   cleared in a new ice_flow_acl_reset_prof_assoc() helper, now shared by
>   ice_flow_acl_disassoc_scen() and ice_flow_acl_reset_prof_id()
> * ice_deinit_acl()/ice_rebuild(): hold hw->fdir_fltr_lock across the
>   whole ACL teardown and acl_prof check sequence, closing a
>   UAF/double-free window between unload and a concurrent reset
> * ice_acl_replay_fltrs(): use orig_q_index instead of the
>   channel-relative q_index, completing the v3 patch 9 change - after a
>   reset, rules steered to the wrong queue under ADQ
> * ice_acl_add_rule_ethtool(): remove the just-created profile
>   association when the duplicate check or ice_flow_add_entry() fails and
>   no filter of that flow type exists, so it doesn't leak
> * ice_acl_replay_flows(): don't recreate a profile association for a
>   flow type with no remaining ACL filters (e.g. all removed while the
>   AdminQ was unusable during a reset), so it doesn't leak
> * ice_acl_free_tbl_sw(): fix kernel-doc - it can send AQ commands unless
>   the caller already cleared fl_profs[ICE_BLK_ACL]; also clear
>   hw->acl_max_fltr (see patch 5)
> * ice_acl_add_rule_ethtool(): also roll back a newly created profile
>   association on the del_entry error path (it skipped the rem_prof label
>   added for the other error paths)
> * Use READ_ONCE(hw->acl_max_fltr) instead of a plain pf->hw.acl_tbl read
>   in the lockless ethtool ACL availability checks, closing an
>   unannotated data race with the reset-time table free/recreate (also
>   used by patch 13)
> * Comments/commit message: explain why
>   ice_flow_acl_reset_pf_profs()/_in_use() split the per-ID change-lock
>   scan into a full probe-time pass and a narrower,
>   acl_hw_prof_assoc-bitmap-driven rebuild-time pass (FW change-lock
>   hold-time limit; PFR teardown frees ACL profiles before
>   disassociating, so rebuild must scrub separately)
> * ice_rebuild(): drop the redundant ice_acl_free_tbl_sw() call. It is a
>   no-op on every real reset path: ice_prepare_for_reset() already freed
>   the table, and ice_init_acl() does not create one while a reset is in
>   progress
> * Correct the @full_prof_scan kernel-doc: the false path resets the IDs
>   recorded in the acl_hw_prof_assoc bitmap, not hw->acl_prof[]
> * Move ICE_ACL_MAX_PROF next to acl_hw_prof_assoc's declaration instead
>   of duplicating it as a literal 128 with a cross-referencing comment
> * ice_init_acl(): publish hw->acl_prof under fdir_fltr_lock together
>   with table/scenario creation, closing a race with ice_rebuild()'s
>   locked acl_prof check
> * ice_acl_create_hw(): scrub this PF's stale ACL HW profile associations
>   before creating the table/scenario, not after, so a create failure
>   can't skip it
> * Reword comments/kernel-doc that described a "shared extraction
>   sequence and range checker" reset: only the extraction sequence state
>   is reset (see patch 10)
> * ice_deinit_acl(): only take fdir_fltr_lock if it was initialized
>   (ICE_FLAG_FDIR_LOCK_INITED, see patch 8)
> * ice_flow_add_entry(): check for an ACL profile left without a scenario
>   before associating it (replaces the check removed from
>   ice_flow_acl_frmt_entry() in patch 9, where it ran after the scenario
>   was already dereferenced)
> * ice_prepare_for_reset(): on PFR with a live AdminQ, clear this PF's
>   scenario slots in its recorded ACL HW profile IDs before deallocating
>   the scenario, instead of leaving them pointing at a released scenario
>   ID until the rebuild-time scrub
> * ice.h: drop the duplicate ice_acl_rem_flow() prototype (already
>   declared by patch 10)
> * ice_acl_rem_flow(): check explicitly whether the SW flow profile still
>   exists (new ice_flow_prof_exists()), instead of treating any -ENOENT
>   from ice_flow_rem_prof() as "already gone", so a failed removal no
>   longer orphans the profile
> * ice_add_ntuple_ethtool(): reject flex byte (user-def) filters routed
>   to ACL with -EOPNOTSUPP (moved here from patch 13, via patch 10), so
>   the flex match is never silently dropped, offloading a broader rule
>   than requested
> * ice.rst: replace the stale "partial mask fields are not supported"
>   sentence with the actual ACL partial-mask scope (moved from patch 10)
> * ice_add_ntuple_ethtool(): when an FDir rule replaces an ACL rule at
>   the same location, program the FDir rule first and remove the ACL
>   rule afterwards, so a failed update keeps the old ACL rule (as
>   already done for ACL->ACL updates); a partially programmed FDir rule
>   is undone
> * ice_flow_free_prof_entries(): free ACL flow entries in SW only,
>   without per-entry AQ invalidation, so reset preparation no longer
>   sends ~4-6 AQ commands per ACL rule before the PFR/live-AdminQ
>   decision (warning flood on device-wide resets, redundant on PFR)
> * ice_rebuild(): don't recreate/replay ACL HW state when the PF entered
>   Safe Mode after a failed DDP reload; only drop the preserved ACL SW
>   state, consistent with probe skipping ACL in Safe Mode
> * ice_init_acl(): don't create the ACL table while a reset is in
>   progress (checked under fdir_fltr_lock). Otherwise a table created
>   between ice_prepare_for_reset()'s ACL teardown and the reset would
>   survive into ice_rebuild() with stale FW IDs
> * ice_prepare_for_reset(): clarify in a comment that FW also reclaims
>   the PF's ACL table/scenario on PFR, so the SW-only fallback with a
>   dead AdminQ does not leak
> * ice_get_fdir_fltr_ids(), GRXCLSRLCNT and ice_add_ntuple_ethtool():
>   report and accept a rule table size that is never below the highest
>   in-use location (new ice_ntuple_get_tbl_size()), so FDir rules placed
>   in the ACL range can still be listed, updated and auto-placed by
>   ethtool's rule manager when ACL cannot be recreated after a reset
> * Comments/kernel-doc: describe the ACL profile table as device-wide
>   with per-PF scenario slots instead of "shared across PFs"
> * ice_acl_create_hw() comment and commit message: device-wide resets clear the
>   ACL profile table too, so stale associations for the rebuild-time scan come
>   only from a PFR with a dead AdminQ or a failed disassociation; after a
>   device-wide reset the recorded IDs are clear or reused by a sibling PF, whose
>   slots are never modified
> * ice_init_acl()/ice_rebuild(): correct comments on the
>   reset-in-progress window: a failed reset clears the reset bits without
>   a rebuild
> * ice_flow_acl_reset_pf_profs()/_in_use(): stop the per-ID scan once
>   hw->reset_ongoing is set, instead of letting each remaining ID poll
>   for the FW change lock for up to its 1s timeout while fdir_fltr_lock
>   blocks the reset handler
> * ice_setup_tc_mqprio_qdisc(): refuse ADQ channel mode with -EBUSY while
>   an ACL forward-to-queue rule targets a queue outside TC0 (new helper
>   ice_acl_has_fwd_fltr_beyond()), see patch 9
> * Commit message: note that Flow Director entries programmed by aRFS
>   are not yet accounted for and take precedence over ACL
>   forward-to-queue actions until a following patch
> * ice_unload(): fix the comment before ice_deinit_acl(): the reset path
>   of the still-running service task is serialized with ACL teardown by
>   fdir_fltr_lock, not fenced by unregister_netdev()
> * ice_acl_add_rule_ethtool(): fix the comment on when a stale ACL entry
>   left by a failed removal is retried
> * Commit message: clarify that an FDir rule rejected only in the
>   asynchronous programming status is not detected, as for any PF FDir
>   rule
> * Commit message: note that ACL stays disabled until the next reload if
>   ice_init_acl() bails out during a reset
> Patch 12:
> * Commit message: name ice_flow_free_prof_entries() as the fourth
>   converted function, and drop the incorrect claim that the call site's
>   `if (e)` guard was folded into the helper
> * ice_dealloc_flow_entry(): reword kernel-doc to describe what it frees
>   and what callers remain responsible for
> * Drop kfree(entry->range_buf) from ice_dealloc_flow_entry(), as
>   range_buf is no longer added in patch 9; commit message: "also frees
>   range_buf and acts via kfree()" -> "also frees acts via kfree()"
> * Commit message: drop the paragraph justifying the `if (!entry)` guard
>   (no caller can pass NULL; the one caller that could already checks
>   before calling)
> Patch 13:
> * ice_fdir_has_input_set_conflict():
>   * only route to ACL flow types ACL supports (IPv4)
>   * return -ENOMEM on allocation failure instead of reporting "no
>     conflict"
> * ice_add_ntuple_ethtool(): only log ACL offload after it actually
>   succeeded, and only route to ACL when ICE_FLAG_ACL_ENA is set
> * Update ice.rst to describe ACL fallback for conflicting input sets
> * ice.rst: scope the ACL-fallback paragraph to the IPv4 flow types ACL
>   supports (tcp4/udp4/sctp4/ip4)
> * ice_add_ntuple_ethtool(): only call ice_fdir_has_input_set_conflict()
>   when ACL is enabled/available and the filter isn't already an ACL
>   (partial-mask) filter, avoiding a spurious -ENOMEM path and redundant
>   segment rebuild when ACL isn't in play
> * Style nits in ice_add_ntuple_ethtool()/
>   ice_fdir_has_input_set_conflict(): %u for fsp->location,
>   reverse-christmas-tree declaration order, drop a dead flow >=
>   ICE_FLTR_PTYPE_MAX check, fix the kernel-doc *Return:* wording for
>   *conflict on error
> * ice_fdir_has_input_set_conflict(): build the test segment first, then
>   read and compare the active FDir profile under hw->fdir_fltr_lock
>   (re-checking ICE_FLAG_FD_ENA), so it can't be freed by a concurrent
>   FDir teardown
> * ice_ntuple_update_list_entry(): also release the FDir profile when an
>   ACL filter replaces the last FDir filter of a flow type
> * ice_add_ntuple_ethtool(): compute ACL availability once; only say
>   "instead of Flow Director" in the ACL offload debug message when the
>   filter was actually redirected due to a conflict
> * ice.rst/commit message: document that a filter offloaded to ACL is
>   rejected if it overlaps an existing FD or ACL filter, that ACL filters
>   don't match tunnel inner headers or have per-filter statistics
> * Commit message: document that ice_ntuple_update_list_entry() releases
>   the FDir profile when an ACL filter replaces the last FDir filter of a
>   flow type
> * ice.rst/commit message: state that the ACL/FDir overlap rejection does
>   not cover tunneled packets, and correct the tunnel note (ACL matches
>   outer IP addresses but inner L4 ports, like FDir's tunnel profile)
> * Suspend aRFS for a flow type while ACL ntuple rules of that flow type
>   exist, and flush its existing aRFS filters when the first such rule is
>   added, since an aRFS Flow Director queue action overrides an ACL
>   forward-to-queue action for the same packet. Document it in ice.rst
> * Publish acl_fltr_cnt before flushing aRFS entries (also on in-place
>   updates of the only ACL rule of a flow type), so aRFS cannot add an
>   entry between the flush and the counter update
> * Track per-aRFS-entry HW presence (in_hw), so the flush also deletes
>   from HW entries that ice_rx_flow_steer() re-queued as INACTIVE after
>   a queue change but that are still programmed with the old queue,
>   instead of orphaning their FDir filter; skip the double active
>   counter decrement for those entries
> * Add arfs_sync_lock serializing ice_sync_arfs_fltrs() (service task)
>   against ice_arfs_flush_fltrs_by_flow_type() (ethtool), fixing a
>   use-after-free where the flush could free an aRFS entry the service
>   task was still adding to or removing from HW through a raw pointer
> * Hold fdir_fltr_lock while freeing/rebuilding aRFS state in
>   ice_remove_arfs()/ice_rebuild_arfs(), so the ethtool-side aRFS
>   readers (flush, input set conflict check) cannot use freed aRFS
>   memory
> * Commit message: the flex byte (user-def) ACL rejection is now
>   described in patch 11, where the check lives; clarify that releasing
>   the FDir profile on FDir->ACL replacement does not re-enable aRFS
>   while an ACL rule of the same flow type exists
> * ice.rst: the aRFS notes list only tcp4/udp4 as flow types suspended
>   by ACL filters, since ACL accepts IPv4 flow types only
> * ice_arfs_flush_fltrs_by_flow_type(): skip the flush once
>   ICE_FLAG_FD_ENA is cleared and assert hw->fdir_fltr_lock is held, so
>   an ACL add racing devlink reinit cannot program FDir deletes through a
>   control VSI being released
> * ice_remove_arfs(): skip hw->fdir_fltr_lock (but still free the aRFS
>   state) when ICE_FLAG_FDIR_LOCK_INITED is clear, so device removal
>   after a failed devlink reinit does not lock a destroyed mutex
> * Init/destroy arfs_sync_lock in ice_init_dev()/ice_deinit_dev(),
>   together with the service task, so devlink reinit no longer destroys
>   it while ice_sync_arfs_fltrs() can still take it
> * ice_fdir_has_input_set_conflict(): report a conflict when Flow
>   Director is disabled, so full-mask IPv4 rules go to ACL on PFs
>   without FDir instead of failing with -EOPNOTSUPP
> * ice_arfs_is_perfect_flow_set(): update kernel-doc to describe the ACL
>   rule gate
> * aRFS flush: warn when deleting an aRFS Flow Director rule fails;
>   describe the aRFS override of ACL conflicts as best effort in ice.rst
>   and the commit message
> * Commit message: clarify that after the last ACL rule of a flow type
>   is deleted, aRFS steers new flows again, while a flow whose entry was
>   flushed stays on its RSS queue until the stack re-requests steering
> * __ice_ntuple_update_list_entry(): when an FDir rule replaces an ACL
>   rule and removing the old ACL entry from HW fails, keep the new FDir
>   rule and log a warning, instead of failing the update and removing
>   the already programmed FDir rule
> * ice.rst and commit message: document that a Flow Director filter
>   overlapping an existing ACL filter of the same flow type is rejected,
>   that flow-type ether Flow Director filters are not considered by the
>   overlap check and take precedence over ACL forward-to-queue actions,
>   and the ADQ restrictions for ACL filters
> * ice_arfs_flush_fltrs_by_flow_type(): kernel-doc notes that after a
>   failed delete the aRFS active counter stays raised and the Flow
>   Director input set stays locked until NTUPLE is toggled or the device
>   is reset
> * __ice_ntuple_update_list_entry(): extend the comment on a failed ACL
>   removal on FDir replacement; commit message documents that the stale
>   entry stays tracked until an ACL rule is added at that location again,
>   the profile is released or reset
> * Move the two pre-existing FDir/aRFS fixes (stale FDir profile after
>   replacing a filter with another flow type, NULL check in
>   ice_is_arfs_using_perfect_flow()) out to the new patches 2 and 3
> v5 [5]:
> * Purely sashiko [10][11] issues fixing. See specific patches for details
> * Add patches 2 and 10
> * The biggest change is the addition of proper reset handling, which was
>   apparently mostly missing in the original code - see patch 10
> v4 [4]:
> * Fix a bug where filters with different flow types would use the same
>   profile, leading to strange behaviour. See patch 5 for details
> * Clean up confusing code using struct ice_fd_hw_prof for ACL. This
>   struct has many members that are not relevant to ACL. Also remove some
>   code that dealt with those extra members (it was redundant). See
>   patches 4, 5, 8, 9
> * Resend for sashiko. v3 failed to be applied and therefore was not
>   analyzed
> v3 [3]:
> * Various minor fixes, mostly reported by sashiko [12] - check individual
>   changelogs. Not all comments were addressed (some were irrelevant)
> v2 [2]:
> * Rebase. Notable conflicts were the removal of ice_status and the addition of
>   libie (which affected AdminQ communication)
> * Reduce the number of defensive NULL checks
> * Use = {} instead of memset for definitions
> * Use kzalloc_obj() instead of plain kzalloc()
> * Move from devm_ to plain allocation for objects that don't require it
> * Move iterator declaration to loop start
> * Move some defines out of structs
> * Fix kdoc (except untouched ice_ethtool_fdir.c functions)
> * Adjust style (err for return variable, spacing, rewrite some comments,
> * commit messages)
> * Remove overly verbose comments
> * Add patches 6, 7, 11 and 12
> * More changes listed in patches (if applicable)
> v1 [1]:
> * Old 2020 version
> 
> [2] https://lore.kernel.org/intel-wired-lan/af025816-d5bb-40b7-a776-36ea4e05221a@linux.intel.com
> [3] https://lore.kernel.org/intel-wired-lan/20260511130710.38801-1-marcin.szycik@linux.intel.com
> [4] https://lore.kernel.org/intel-wired-lan/20260521115000.4637-1-marcin.szycik@linux.intel.com
> [5] https://lore.kernel.org/intel-wired-lan/20260702103007.97020-1-marcin.szycik@linux.intel.com
> [9] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260917183927.2692068-1-anthony.l.nguyen%40intel.com
> [10] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260603220828.829969-1-anthony.l.nguyen%40intel.com
> [11] https://sashiko.dev/#/patchset/20260603220828.829969-4-anthony.l.nguyen@intel.com 
> [12] https://sashiko.dev/#/patchset/20260409120003.2719-1-marcin.szycik%40linux.intel.com
> 
> Lukasz Czapnik (2):
>   ice: fix stale FDir profile after replacing a filter with another flow
>     type
>   ice: use ACL for ntuple rules that conflict with FDir
> 
> Marcin Szycik (6):
>   ice: fix aRFS being disabled by a rejected ntuple rule
>   ice: fix NULL pointer dereference in ice_is_arfs_using_perfect_flow()
>   Revert "ice: remove unused ice_flow_entry fields"
>   ice: use plain alloc/dealloc for ice_ntuple_fltr
>   ice: add ACL reset recovery and NTUPLE feature toggle
>   ice: re-introduce ice_dealloc_flow_entry() helper
> 
> Real Valiquette (5):
>   ice: initialize ACL table
>   ice: initialize ACL scenario
>   ice: create flow profile
>   ice: create ACL entry
>   ice: program ACL entry
> 
>  .../device_drivers/ethernet/intel/ice.rst     |   64 +-
>  drivers/net/ethernet/intel/ice/Makefile       |    3 +
>  drivers/net/ethernet/intel/ice/ice.h          |   32 +
>  drivers/net/ethernet/intel/ice/ice_acl.c      |  317 ++++
>  drivers/net/ethernet/intel/ice/ice_acl.h      |  162 +++
>  drivers/net/ethernet/intel/ice/ice_acl_ctrl.c | 1225 ++++++++++++++++
>  drivers/net/ethernet/intel/ice/ice_acl_main.c |  683 +++++++++
>  drivers/net/ethernet/intel/ice/ice_acl_main.h |   13 +
>  .../net/ethernet/intel/ice/ice_adminq_cmd.h   |  288 ++++
>  drivers/net/ethernet/intel/ice/ice_arfs.c     |  206 ++-
>  drivers/net/ethernet/intel/ice/ice_arfs.h     |   18 +-
>  drivers/net/ethernet/intel/ice/ice_ethtool.c  |    5 +-
>  .../ethernet/intel/ice/ice_ethtool_ntuple.c   | 1029 ++++++++++---
>  drivers/net/ethernet/intel/ice/ice_fdir.c     |    3 +
>  drivers/net/ethernet/intel/ice/ice_fdir.h     |    2 +
>  .../net/ethernet/intel/ice/ice_flex_pipe.c    |   19 +-
>  .../net/ethernet/intel/ice/ice_flex_pipe.h    |    3 +
>  drivers/net/ethernet/intel/ice/ice_flow.c     | 1281 ++++++++++++++++-
>  drivers/net/ethernet/intel/ice/ice_flow.h     |   45 +-
>  .../net/ethernet/intel/ice/ice_lan_tx_rx.h    |    4 +
>  drivers/net/ethernet/intel/ice/ice_main.c     |  366 ++++-
>  drivers/net/ethernet/intel/ice/ice_type.h     |   23 +
>  drivers/net/ethernet/intel/ice/virt/fdir.c    |    4 +-
>  23 files changed, 5523 insertions(+), 272 deletions(-)
>  create mode 100644 drivers/net/ethernet/intel/ice/ice_acl.c
>  create mode 100644 drivers/net/ethernet/intel/ice/ice_acl.h
>  create mode 100644 drivers/net/ethernet/intel/ice/ice_acl_ctrl.c
>  create mode 100644 drivers/net/ethernet/intel/ice/ice_acl_main.c
>  create mode 100644 drivers/net/ethernet/intel/ice/ice_acl_main.h
> 

