Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D947B606A339
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 17:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=1ngew4MF;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QSxAD8jW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B2B9060816;
	Tue, 22 Dec 2026 17:21:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y238qw5U0fBR; Tue, 22 Dec 2026 17:21:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1791B608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797960093;
	b=kEv4HPvABwiZkxBCjMAiSL+l8vkR3e0aHM5qM7r1JjQx2WV3+O8fhFarxUCGsIk8VoN0
	 rmDqt9mlltE6OFkTm0UaDWtV060cHEBO8FkNeOdcp4NtHFJj0Wh04zCwXbDdcLlvhhqcL
	 C25qYK5mNx2Rw/+XY/nN9HQ1Ti3iNGua2AAM8h0GhcW77tOCJrqjQbWFfeEVASlCgVjTs
	 fRP5wLhTDKeQA/qPGQiZd4TiGMX2kIc8+fkTny/SOtaNM/RYhyUZHJnGJ557J+vBesHxO
	 gxwBRbk+wRNpIWgoBGLkBlK0sIHVGdzkigoNTN9V+pJ7+IacEwxhUjITqmTtloYdXFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797960093;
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
	bh=1s70dHEnAcgQ6wNWEPo8wI3hr1hYZLAQ3/LyB5XVTPQ=;
	b=GoP+IN7FAcNATOPHEjJyVaSrWLYihZPqwV3Gc9ZoXVlS+/wGsLZaJJU6WKG/Tbr//q7D
	 hMeojQE18/zDIeeMMHEpgIiPgTI56Ru/aGLZ6BIVxQk7jZM02tIQVPOdoYWoJ37N2KFod
	 l0tHnvIn7yrK00BIwZhLB5KdzkU2J1BXbdIuw+utoRCSGu+VbBEBFPrB4ATL3fcPyO6uE
	 LylTNbtCL6BCtpTs73jKx+tTxXJ4oaSRdjmwPtpNDKrkeUwUqLe5uhj7pYjszCP1A7zK2
	 xVcivj0GhC6x4Q+W79kcPXcFaRz5hlZ6azv8UEuj1knqb11xVc7vZkBH92/cB4R9pLA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797960093;
	bh=1s70dHEnAcgQ6wNWEPo8wI3hr1hYZLAQ3/LyB5XVTPQ=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1ngew4MFhwA5ef5j+koUThQWtIEP75WrcTQFfsocCTbAmW4i4hOhmAcKob2fkvhw2
	 ratgBhZTZgVU35N4wBqkhV/bkqC0OcMb14XBdjIM8LkSXx5bDMH79sI6P9crH0U1Oe
	 RjnlaTad87ErC6zS8toUxPYsk3hMPi2dqCLInZpPCHPCQ3Ky7S6Wr6KO6DBjCpwm80
	 A+KIzvh7kGVTMpAKPbvEATOklVpyhF6EtPpFXWeweVQHXCphP5bTawkjTbQZEAF5Xt
	 ehJcmdMDbrQ6xJKK9/XXlkca/6N04r3XfiDInrLmd4B4Q9JpS0lIV5rsmZ+pl3pjou
	 lUmfvfVlnpikQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1791B608D2;
	Tue, 22 Dec 2026 17:21:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F308F6C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:21:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D8B7E40149
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:21:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XYN9Ag7Oy6B2 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 17:21:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4C74B400C8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.19
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=QSxAD8jW
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4C74B400C8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797960090; x=1829496090;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=1s70dHEnAcgQ6wNWEPo8wI3hr1hYZLAQ3/LyB5XVTPQ=;
 b=QSxAD8jW03PMyjqt/TNa36jVRA1RNuK+kV5Y5vAAWLfiOwHhLsHFvVf+
 zJ07ASEPPNG2oGhwLgdWSbUXTJMmhgsTTJX29rNDZ6f9oRfoz+jzpgOEL
 04RENcILGr8/B62ZPYHwhib+6axEfrdLF/Rwl3+K3ULBS+VkiGFriRHxb
 W8NXfD3EgBYkGMn5g5Yps4BmHhURPcfy9R3PbMa3EZ68Q/ahffpZcEV7R
 KN7dTDHzoGWpwRNxnqfJOfOxGj0tDGtuXP1EYylznRjJlEVya9LEAtUHk
 qJUR+MOC78Z/Ygl1cB8ziQ6WKAHk8nnVZk+oisxXEjeqMvaiJzhTyzMAT A==;
X-CSE-ConnectionGUID: CY5XRHDYSaCkK18s3b0KuQ==
X-CSE-MsgGUID: naCAChN4RoqOXLa7ELaibQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7093196"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7093196"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:21:24 -0800
X-CSE-ConnectionGUID: MPZ4jyrFQAqpUukeolJc3w==
X-CSE-MsgGUID: x4lOkdSqQquJF14vYXNqjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19805643"
Received: from mszycik-mobl1.ger.corp.intel.com (HELO [10.94.249.113])
 ([10.94.249.113])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:21:23 -0800
Message-ID: <aa49a120-b908-4818-8df7-8c852f59a1d9@linux.intel.com>
Date: Tue, 22 Dec 2026 18:21:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v7 01/13] ice: fix aRFS being disabled by a
 rejected ntuple rule
To: sashiko-reviews@lists.linux.dev, intel-wired-lan@lists.osuosl.org
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
 <20261218140021.20529-2-marcin.szycik@linux.intel.com>
 <sashiko-outbox-277875@kernel.org>
Content-Language: en-US
From: Marcin Szycik <marcin.szycik@linux.intel.com>
In-Reply-To: <sashiko-outbox-277875@kernel.org>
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

On 18.12.2026 15:12, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ice: delayed fdir_perfect_fltr clear widens aRFS race in
>   ice_fdir_rem_flow()
> --
> 
> commit 6060720aafdbaa3cd19f4ffa0fe9a118bab8caf1
> Author: Marcin Szycik <marcin.szycik@linux.intel.com>
> 
> ice: fix aRFS being disabled by a rejected ntuple rule
> 
> This commit moves ice_cfg_fdir_xtrct_seq() in ice_add_ntuple_ethtool()
> under fdir_fltr_lock after the location, capacity, and duplicate checks.
> It also defers updating hw->fdir_perfect_fltr until after
> ice_fdir_set_hw_fltr_rule() succeeds or returns -EEXIST, and clears the
> bit in ice_fdir_rem_flow().
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
>> index 8805f0efe9773..4ed1889a877d8 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
>> @@ -400,6 +400,7 @@ ice_fdir_rem_flow(struct ice_hw *hw, enum ice_block blk,
>>  		prof->fdir_seg[tun] = NULL;
>>  	}
>>  	prof->cnt = 0;
>> +	clear_bit(flow, hw->fdir_perfect_fltr);
>>  }
> 
> [Severity: Medium]
> Can clearing hw->fdir_perfect_fltr at the end of ice_fdir_rem_flow()
> widen a race with softirq aRFS steering?
> 
> Because ice_cfg_fdir_xtrct_seq() now defers assign_bit() until after
> ice_fdir_set_hw_fltr_rule(), replacing a default 4-tuple input set with a
> non-perfect rule leaves hw->fdir_perfect_fltr set while
> ice_fdir_erase_flow_from_hw() sleeps on AdminQ calls:
> 
> CPU0 (ethtool -N)               CPU1 (<softirq> / kworker)
> ice_cfg_fdir_xtrct_seq()
>   ice_fdir_set_hw_fltr_rule()
>     ice_fdir_rem_flow()
>       ice_fdir_erase_flow_from_hw()
>         [sleeps in AdminQ]
>                                 ice_rx_flow_steer()
>                                   ice_arfs_is_perfect_flow_set() == true
>                                   queue 4-tuple aRFS entry
>       clear_bit(flow, ...)
>     install non-perfect profile
>                                 ice_sync_arfs_fltrs()
>                                   ice_arfs_add_flow_rules()
>                                     ice_fdir_write_fltr() <-- wrong profile
> 
> ice_sync_arfs_fltrs() neither holds hw->fdir_fltr_lock nor re-checks
> hw->fdir_perfect_fltr, so it programs the queued 4-tuple aRFS rule against
> the newly installed non-perfect profile.  Traffic matching the reduced key
> is then mis-steered to the aRFS queue and the active aRFS filter count
> remains non-zero after hw->fdir_perfect_fltr is cleared.
> 
> Moving clear_bit(flow, hw->fdir_perfect_fltr) before
> ice_fdir_erase_flow_from_hw() would stop ice_rx_flow_steer() from
> observing the flow as perfect during profile teardown.

Valid. with assign_bit() deferred until after ice_fdir_set_hw_fltr_rule(), the
bit stays set across the sleeping teardown in ice_fdir_erase_flow_from_hw(),
whereas before this patch it was already clear at that point. Nothing in the
teardown path reads the bit, so moving the clear_bit() to the top of
ice_fdir_rem_flow() (after the !prof early return) is safe and keeps the intent
of the current change.

However, I don't think the issue is significant enough to respin the whole
series. Will fix if there are more versions.

The remaining part of the race (entries queued before the clear, and re-queued
entries written later by ice_sync_arfs_fltrs() without a re-check) is
independent of where the bit is cleared and predates this series. Closing it
needs aRFS/FDir serialization and is out of scope here.

Marcin
