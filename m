Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA7A606A323
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 12:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LD0UH/5l;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=APT3Ax5/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9DC4381EE2;
	Thu, 17 Dec 2026 12:31:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JY_hpqs-78_F; Thu, 17 Dec 2026 12:31:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EF2A381FF9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510691;
	b=sewqs27HS5341n5HrRBlw0r+wNK6iD4hIj23TsdXUKTsY+kt0trjJO6o5+RBtv5KNwbk
	 XzLqTGbLd25rpZX1pVhjQMzvxfdD1tc/2rs1tI4O4YmesAtTXDUgCi2on4ViWm6Ffmv2h
	 Tib8lRRIxNLPbNqpz4xU8qvme9PkUjERi36e5XOiw3fLYomkQWzDRtNzRFQKKOHbicIcB
	 OKepavjojqU7IjnhA+qFiTVjzN9Fqn6w2HPf4fiqUoTCNHzmofwy88NAO+Z+AO8AE6ALk
	 LOgghLG//WxuEUTR3h23JWeB1FRCRTV0BfFKoSxfo+HahVyoKQGSzIeVHIG7BwBb/gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510691;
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
	bh=F9oc4TVvqS6k1A03lioY1ObkrJenBP3dcp5kFW+a2Yc=;
	b=ahDydmPy56NrCkwkNJpgyThUBGJsdNN9KtPdNk1LNEVy1Utn4aI2opO4IPBV09wwWGw6
	 0V8ktvR2fwWapPNds39shogvRkBGl5wYGSmG6eKVMXO+eEwf7ENYUpoqIMlA+sdRp+l5l
	 Wddd9LhLWQfAtDEeb/mFmjWE3dQ5Wxjjw6F8lo624PlK+EcN1Qx2P1HFvMJ0cR2aRYNZa
	 sDUOq05bMlRhH+s151U986u/uzJrNNPadndaHQPDeba08R6KCJJcZnK6/xxcR+u9uC2PR
	 18fpVQ9DQHX0KOshAULUxo4kVjqzL+mYezZ8+L4WXdoS4i2a15PPewmzQ/jVFn4Sm5A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797510691;
	bh=F9oc4TVvqS6k1A03lioY1ObkrJenBP3dcp5kFW+a2Yc=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LD0UH/5lgtUKKNGmICu4mbR8huSZnFrzIAuYZHsitbIcvM74HIdiVvx3OXuMXf/fI
	 Nmn81ONc6uaJLLOEn+ftlHjRxCPDMR7u9jV0rqVPISGGWxG6jiM6wlav+d1SF5NRv1
	 hfqFHUE7x7iJcpE/xo/eiYiAnxx2/ppgXg4qx6r0G20ibwrDsTnitBpX6DTi+Q3j/7
	 jHTBZ4vDBsz1psfgyXKhYxpBPWXUECae3KH2Q3WdxBaURf6XGL9e4ImS8TMbuybJgf
	 9ju1vOmWmWIm/hnJBMA3IJoL1x1mCuI/r4W4A3g7UwlLBUwfx5ZqibJspETt9omYnH
	 kLdopH4H+haxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF2A381FF9;
	Thu, 17 Dec 2026 12:31:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C3E29D7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 12:31:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B4F4D40FD1
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 12:31:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cpcUlGHsI90m for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 12:31:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B516740F84
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.14
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.14;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=APT3Ax5/
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B516740F84
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 12:31:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797510688; x=1829046688;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=F9oc4TVvqS6k1A03lioY1ObkrJenBP3dcp5kFW+a2Yc=;
 b=APT3Ax5/Y+vcmMzdI/HSSc46v0KuAm1QPp5krYP927qxnrXkK2x/1YZm
 y3jJyC+E1m5ufliPnlNUNANFZiRsczRDW8vaN2Z9EjzwMeBf4uv1enmMm
 dKB6iX14ZOCsgOafhXl2SrQqjLI52PK6cul8PMv4GwvDILlI3N2ifR3hd
 Ij65lLz0xJZRDLDsLzmqgSjwxoEw90yqSdcKdqHJlAER1o8tpLzFftqwZ
 /b4xhk++yskrfr8hqx6aQI/Pmek1ZDCpj0K3IJDr9+8OoyVPmLO7xeK/I
 zzvgv20KS2kWwYJiJURxTtLNVN5w7Cie+u2e+dMrgFUe7+8u0wKAnAakd g==;
X-CSE-ConnectionGUID: AUN/aSDNR+OPDKIxFJ+LAg==
X-CSE-MsgGUID: vzRI6FtaTlmyMW5uGRezVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6569549"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6569549"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:31:24 -0800
X-CSE-ConnectionGUID: hnXh8JHVR521/Zbp0qL1Tg==
X-CSE-MsgGUID: M/m3UjlaQ0WQxZA7bl8ntA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19401460"
Received: from mszycik-desk.igk.intel.com (HELO [10.217.160.251])
 ([10.217.160.251])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:31:24 -0800
Message-ID: <e6078050-d2f5-42b0-ae7b-794d10a1cd3d@linux.intel.com>
Date: Thu, 17 Dec 2026 13:31:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v6 01/13] ice: fix aRFS being disabled by a
 rejected ntuple rule
To: intel-wired-lan@lists.osuosl.org
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
 <20261215191529.23032-2-marcin.szycik@linux.intel.com>
 <sashiko-outbox-271335@kernel.org>
Content-Language: en-US
From: Marcin Szycik <marcin.szycik@linux.intel.com>
In-Reply-To: <sashiko-outbox-271335@kernel.org>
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



On 15/12/2026 20:28, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ice: stale fdir_perfect_fltr bit when
>   ice_fdir_set_hw_fltr_rule() fails
> - [Medium] ice: TOCTOU race between delayed assign_bit() on
>   fdir_perfect_fltr and aRFS
> --
> 
> commit 1a8a1f06efcd731334a237c19dc187897a986ee2
> Author: Marcin Szycik <marcin.szycik@linux.intel.com>
> 
> ice: fix aRFS being disabled by a rejected ntuple rule
> 
> This commit defers programming the Flow Director input set in
> ice_add_ntuple_ethtool() until after the location, capacity, and duplicate
> checks under fdir_fltr_lock, and moves the fdir_perfect_fltr update in
> ice_cfg_fdir_xtrct_seq() after ice_fdir_set_hw_fltr_rule() succeeds or
> returns -EEXIST.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
>> index 8805f0efe9773..d90d9f53f39a4 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
>> @@ -1390,18 +1390,20 @@ ice_cfg_fdir_xtrct_seq(struct ice_pf *pf, struct ethtool_rx_flow_spec *fsp,
>>  
>>  	fltr_idx = ice_ethtool_flow_to_fltr(fsp->flow_type & ~FLOW_EXT);
>>  
>> -	assign_bit(fltr_idx, hw->fdir_perfect_fltr, perfect_filter);
>> -
>>  	/* add filter for outer headers */
>>  	ret = ice_fdir_set_hw_fltr_rule(pf, seg, fltr_idx,
>>  					ICE_FD_HW_SEG_NON_TUN);
>> +	if (ret && ret != -EEXIST) {
>> +		/* could not write filter, free memory */
>> +		goto err_exit;
>> +	}
>> +
>> +	assign_bit(fltr_idx, hw->fdir_perfect_fltr, perfect_filter);
> 
> [Severity: Medium]
> Can jumping to err_exit here leave hw->fdir_perfect_fltr stale when
> ice_fdir_set_hw_fltr_rule() fails after removing the old profile?
> 
> When replacing a default 4-tuple profile with a non-perfect rule,
> ice_fdir_set_hw_fltr_rule() erases the old profile via ice_fdir_rem_flow()
> before calling ice_flow_add_prof() and ice_flow_add_entry().  If either
> fails, no hardware profile remains, but fdir_perfect_fltr stays set.
> 
> aRFS then keeps submitting 4-tuple rules against a nonexistent hardware
> profile, while ice_fdir_do_rem_flow() skips recreating the default
> profile.  Clearing the bit in ice_fdir_rem_flow() when blk is ICE_BLK_FD
> would keep the bitmap in sync with hardware.

Looks valid and worth fixing.

> [Severity: Medium]
> Does delaying assign_bit() until after ice_fdir_set_hw_fltr_rule() open a
> race with aRFS while the hardware profile is being replaced?
> 
> ice_rx_flow_steer() reads hw->fdir_perfect_fltr locklessly in softirq
> context, and ice_sync_arfs_fltrs() programs queued entries without taking
> hw->fdir_fltr_lock or re-checking fdir_perfect_fltr.  Keeping the bit set
> across the sleeping AdminQ calls in ice_fdir_set_hw_fltr_rule() allows:
> 
> CPU0                                CPU1
> ice_cfg_fdir_xtrct_seq()
>   ice_fdir_set_hw_fltr_rule()
>     ice_is_arfs_using_perfect_flow()
>       /* false */
>     ice_fdir_rem_flow()
>     ice_flow_add_prof()
>       /* installs non-perfect prof */
>                                     <softirq>
>                                     ice_rx_flow_steer()
>                                       ice_arfs_is_perfect_flow_set()
>                                         /* still true; queues entry */
>                                     ice_service_task()
>                                       ice_sync_arfs_fltrs()
>                                         ice_arfs_add_flow_rules()
>                                           ice_fdir_write_fltr()
>                                             <-- writes to non-perfect prof
>   assign_bit(..., false)
> 
> This programs a 4-tuple aRFS entry against the reduced input set,
> mis-steering all traffic matching that reduced key to the aRFS queue and
> leaving the active aRFS counter non-zero after fdir_perfect_fltr is
> cleared.
> 

