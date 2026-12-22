Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A64606A69B
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 17:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=iHNUqM1x;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JpCMGCYc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C680A608F3;
	Tue, 22 Dec 2026 17:21:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nR2SSuOpN-Af; Tue, 22 Dec 2026 17:21:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1F1E560907
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797960103;
	b=QGwYB+6zR5TcmskcYIrRaYXiYOumiQgbVvnGoMCoURm2z76BBhGx57HuzJb818MdarIO
	 ZeCI2tZzT2SJ5eTZ5EHtDl5fBFyF19nBBOoOVbyiJ51hTFiXRNN2YJA+gyuE6S4xiJ5nj
	 jbqqUPi5ofEzw+NnCSg4jiV9uFBv2jgvEI5PuZF0JhsNG0IPDn28RKWZ77vxWQyLOEsce
	 Q8ZETK9dhZnfw6kT0wXiyo51W+xLykBah6Ytt/1kqTdhdCPLdkvO5xIa0So3tM/eqJi2L
	 eIqLZki+YWSduYrxkiLbHaAyraYtTPRQFSeAl6GZ0Xw5o+eK0035pCwHXjsnYdee+iQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797960103;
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
	bh=y90t1mjL2LsxAXHD0glCOmRujySaJ+6XZo3IZOaDCZk=;
	b=GNTrk8347ffevBmJnkuERUjDerDEMcWFJHACLniDYTRjIUYMDhL/1GuDcuFy9OZPqQML
	 3+ifcE7DTli1rMxeZhB1dcSsZ6vF6sc1wIWZkXFdBYfKcj0b7yMXx4j6AVg3ATHLA2L0U
	 RMYrtesQ6WCz1AADdH9GTFJznLcrCUSLfsa8Tn5ZC32GB5G4roV6ZG+mBn9B8sai7xzxl
	 5E/Vei/31n6kbrdIN01dYPrqpPQOTACCszx6sF65wb9vV8uQBkOoridXowuAe9ONtDpfD
	 kv8HNb89xO7ZKRYIzlPOAVFf94rNCD7waKUDR7go6J7PkI9u1gAugi7Tt7xZ2idlzMQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JpCMGCYc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797960103;
	bh=y90t1mjL2LsxAXHD0glCOmRujySaJ+6XZo3IZOaDCZk=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iHNUqM1x8x4X7IGqtkpXwRZc3w3ax9bil+/uKD3l859S2fUFvNyUne5lvE6FsoH2O
	 OsPZmwjnd+e3ph+7SJ99bMGyPCUM7a05aVcZy08CZEtAHnKhfsL9w+wTgsxqCDXrcW
	 KDzxG25GRbV4GLwexZG/qGTTJ9I8v3TFOWDlH6M3nJYFKnZ1dBDHOktaEyqgkifmol
	 ej7DXiBV6ClcEgxqbySdoqY8a/73j/x9bDBozBQAKYck6R9v+NTQ7ht/9aixPRCX79
	 bJj457bbg9Rkzt0yEw+Bi29tkt+WCN4KRT0k51Ni09MCuCcwAPOINAUfq9kj3nNqUg
	 xxa46jLRfFliw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F1E560907;
	Tue, 22 Dec 2026 17:21:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 13B836C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:21:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EDD9960907
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:21:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aEjHPH4uHNKP for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 17:21:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E62A8608F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.19
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=JpCMGCYc
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E62A8608F3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 17:21:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797960100; x=1829496100;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=y90t1mjL2LsxAXHD0glCOmRujySaJ+6XZo3IZOaDCZk=;
 b=JpCMGCYcsrvN/6dnqyPVdqzalh8yfnWxHp4jN1qeFNAr6BobLgtdGq8S
 NMFViReoyErKdU8Jx5swpycd0sUm14iTUVuEza+CVPo4z8IRFAy+QyvYZ
 zFn9nGiLo57Kvmz7lFU+OUXHXYTuKwL/09rpyJzPGkFA3BdvwlmaL0zNE
 A6kD2Kx0CQKd0Je7jH2dLvw667y41Nsw8300mBZZWlgxu0tkI7SCKVrEw
 OO3Fp7jvINPgR7XxTmjcMx808+NSrZxTTgZkxj0r63Nvm38j28E9uZOVZ
 veuwhE1Pb62Fn6/sDgB7QuDQZH+U6zY4KGdhjLF2X3bP2QYGsMAb9xhvu g==;
X-CSE-ConnectionGUID: 9dDa67LLTQCcE5+QyM3qnQ==
X-CSE-MsgGUID: gMJd1knYQD6GH7B/ynUVWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7093222"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7093222"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:21:40 -0800
X-CSE-ConnectionGUID: NNBuIvY7RnG376q4tM2+Yg==
X-CSE-MsgGUID: avP18aH4SKiYghTwPwGVfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19805678"
Received: from mszycik-mobl1.ger.corp.intel.com (HELO [10.94.249.113])
 ([10.94.249.113])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:21:39 -0800
Message-ID: <5a1e1c13-3845-48d1-bc82-8d747fd5c849@linux.intel.com>
Date: Tue, 22 Dec 2026 18:21:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-next v7 09/13] ice: create ACL entry
To: sashiko-reviews@lists.linux.dev, intel-wired-lan@lists.osuosl.org
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
 <20261218140021.20529-10-marcin.szycik@linux.intel.com>
 <sashiko-outbox-277890@kernel.org>
Content-Language: en-US
From: Marcin Szycik <marcin.szycik@linux.intel.com>
In-Reply-To: <sashiko-outbox-277890@kernel.org>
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

On 18.12.2026 15:19, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ice: shared ACL HW prof_id clobbered by
>   ice_flow_acl_set_xtrct_seq()
> --
> 
> commit 9c15359ad80654bc82b22e2924e0fe3b79aa2155
> Author: Real Valiquette <real.valiquette@intel.com>
> 
> ice: create ACL entry
> 
> This patch adds software formatting for ACL flow entries and actions, and
> programs the hardware ACL profile extraction sequence and PF scenario
> association.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethernet/intel/ice/ice_flow.c
>> index 9047860f1be04..1ba284f6a5552 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_flow.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_flow.c
> 
> [ ... ]
> 
>> +static int ice_flow_acl_set_xtrct_seq(struct ice_hw *hw,
>> +				      struct ice_flow_prof *prof)
>> +{
>> +	struct ice_aqc_acl_prof_generic_frmt buf = {};
>> +	struct ice_flow_fld_info *info;
>> +	u8 prof_id = 0;
>> +	int err;
>> +
>> +	err = ice_flow_get_hw_prof(hw, ICE_BLK_ACL, prof->id, &prof_id);
>> +	if (err)
>> +		return err;
>> +
>> +	/* ACL HW profile IDs are allocated as dedicated resources, so this
>> +	 * PF is the only legitimate user of prof_id. Any other PF's scenario
>> +	 * slot still set in the profile is stale (e.g. left behind when that
>> +	 * PF was reset and FW released the ID) and the extraction sequence
>> +	 * may describe that PF's old layout, so always program this
>> +	 * profile's extraction sequence and invalidate all other slots.
>> +	 * Hold the change lock so this does not interleave with a sibling
>> +	 * PF's query-modify-program of the same device-wide table entry.
>> +	 */
> 
> [ ... ]
> 
>> +	memset(&buf.pf_scenario_num[0], ICE_ACL_INVALID_SCEN,
>> +	       ICE_AQC_ACL_PROF_PF_SCEN_NUM_ELEMS);
>> +
>> +	/* Update the current PF */
>> +	buf.pf_scenario_num[hw->pf_id] = (u8)prof->cfg.scen->id;
>> +	err = ice_aq_program_acl_prof_xtrct(hw, prof_id, &buf, NULL);
> 
> [Severity: Medium]
> Can prof_id actually be shared across PFs here, causing this memset() to
> clobber sibling PFs' scenario slots?
> 
> ice_add_prof() calls ice_find_prof_id_with_mask() before ice_alloc_prof_id(),
> and only ICE_BLK_FD is excluded from profile reuse:
> 
> drivers/net/ethernet/intel/ice/ice_flex_pipe.c:ice_find_prof_id_with_mask() {
>     ...
> 	if (blk == ICE_BLK_FD)
> 		return -ENOENT;
>     ...
> }
> 
> For ICE_BLK_ACL, ice_fill_tbl() populates hw->blk[ICE_BLK_ACL].es.t from
> the DDP package's ICE_SID_FLD_VEC_ACL section identically on every PF.  If
> an ACL profile matches one of those preloaded entries, ice_add_prof() reuses
> that prof_id instead of allocating a dedicated one, so invalidating all
> other slots in buf.pf_scenario_num[] breaks active ACL rules on sibling PFs.
> 
> On teardown, ice_flow_rem_prof_sync() also calls ice_flow_acl_disassoc_scen()
> before ice_rem_prof() checks es.ref_count[prof_id], clearing the PF's
> scenario slot while another profile on the same PF still shares prof_id.
> When es.ref_count[prof_id] drops to zero on a DDP-reused ID,
> ice_prof_dec_ref() then zeroes es.t and calls ice_free_prof_id() on an ID
> that was never allocated.
> 
> Excluding ICE_BLK_ACL alongside ICE_BLK_FD in ice_find_prof_id_with_mask()
> would ensure every ACL profile gets a dedicated HW profile ID.

Invalid. ACL HW profile ID being reused across PFs via
ice_find_prof_id_with_mask()) cannot happen.

ACL HW profile IDs come from ice_alloc_prof_id(), which always requests a
dedicated resource, so firmware hands each ID to exactly one PF.
ice_find_prof_id_with_mask() only searches this PF's SW copy of the ES table,
which holds the DDP-seeded entries plus this PF's own allocations, never a
sibling's.

In all packages, the ACL field-vector section (ICE_SID_FLD_VEC_ACL) holds no
usable entries: every word is ICE_PROT_INVALID/0x1ff. Every ACL extraction
sequence built here contains at least the IPv4 source/destination address words
(ICE_PROT_IPV4_OF_OR_S), so neither a package entry nor a zeroed entry can ever
match it, and ice_add_prof() always allocates a new ID.

The four supported ACL flow types (tcp4/udp4/sctp4/ip4) have distinct field
vectors, so a HW profile is not shared even within one PF: its ref_count is
always 1, and ice_flow_acl_disassoc_scen() before ice_rem_prof() removes the
only user. ice_prof_dec_ref() therefore only frees an ID that
ice_alloc_prof_id() handed out. The same flow types on two PFs of one device
have disjoint HW profile IDs.

Marcin
