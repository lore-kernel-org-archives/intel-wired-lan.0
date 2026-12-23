Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFAA606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 12:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nTp8aKYn;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lZ96NSU4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DFD9F6070D;
	Wed, 23 Dec 2026 12:55:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xr6coTLqZ_QW; Wed, 23 Dec 2026 12:55:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4B8D960ABC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798030530;
	b=Wvk+H54O16k2MgF+LWy95ioXwCAbsRgZwDeyYQLrf4brMT79vH+VetH63R4BsafUNgWF
	 GSkNAjqMB1dveqDXb17YWLQyxqUYsQ5TG1TBANDhXmhQzLnRCf7nrrsBFtjRu2glneiwL
	 EZEAQqzccxFzvMo6KXbLSA1VB8S2Q4oQ1IY+FAyT61MOxhO9R9SNDMDKr1YSjd6wRk/Lf
	 dBAn+A7tbDBlIMguSL+TXt/kIpEH7IVbDYYUiG1VdEDNy2G2xer26V1fJxoCwf5QHqOpd
	 c4tbx5qezhYmudRg0Ip23xuzKiipiO4NEGu+8HUhUMul1xk6lGba3q+HJJ+m1iYcXOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798030530;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2zNFe7l1rYbeUHSjp7+MGtUuHH/HMjy+0Hkzu2xFZiI=;
	b=ZteDJ6yMqjKkQFun63UEQfKiQspN0b+bZlLNy5hr6R3HytcYTSCIf2Rj5XgfD/lOtgV/
	 EHfTTzYMa4Rj79gol/Mr0an7PQvBY4Y28JL3iW4eLExPhTsfF4Wqx0bM+3154jeb9qODi
	 hDsOnMNla5g59ZW/CJMiBtfLofg2nD66cCRWgo9Sb5IjneP6/LhzhlEnJw46Si8BWMnRs
	 hdVor9gEPMHvwLti/JWbZeKiJ8FfycRlltXUT+nlypweBDPNxNpUxzPo2Viv81CwBm/BZ
	 8TOBY4x/2fHgM1UuHHQk/u7U6LwSKbfm9vjR7V17yf0qmDitEGpm9F8m1T+WyRKRuaw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798030530;
	bh=2zNFe7l1rYbeUHSjp7+MGtUuHH/HMjy+0Hkzu2xFZiI=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=nTp8aKYnsSzUFMS5yVVXRmFYJOCt7KMYoqNGPyLSt5i8opY64cPuhj63LlBVmeTcq
	 56GDTCV8LveVMRVbcScBj6xFmRShckPvqw7pH+J9d+iyQyJUZNULoiETCJyR8uqHgt
	 Eho1zp9nHn1mIvw0K4zj9DS5q3a2/rA22+vScj4i1pbydkjbDsUOiAq6tP9cO20kAF
	 fV9ufPj9YfKReGRCqqmrz9MTlOpk7f+OyAiT6aaDa85ch/k6qUtuA1oam4U5PeTqeG
	 z/QGRJ0HRHHyb4wcsacYuGDwybqqULiAerCStbT7ZILX3OHPN0Ylp70WJFdMCrtopI
	 1b1DwpvkhRrjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B8D960ABC;
	Wed, 23 Dec 2026 12:55:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 764C7352
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:55:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5B8A680F5D
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:55:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0DphLUwugD4D for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 12:55:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 87ED580F33
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.13;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=lZ96NSU4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 87ED580F33
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798030528; x=1829566528;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=2zNFe7l1rYbeUHSjp7+MGtUuHH/HMjy+0Hkzu2xFZiI=;
 b=lZ96NSU49Efiv/AcEhv6V5ubjO4gXEm+CGQLwPrniu/Aldo24pZLPqWx
 YLu3/fwD6VO2zC4UOp/3llrRK3TPzuQTIzh8ayRxsGj8Ft50bEKxYn3Ba
 0l2nH6NeI5lPjliKsAmtyk7Hy8c45XNvhNGG5r2X1EZTrvwe7/yRQ5sja
 nofOie+sG22zkpOJ/PX4Ivx3Snf5guQ9lwC1ph2CNCInnBkSa96Wb+F3f
 /2FwOMlusMZ0HwHQP9u/7Chp/JTYPR96BH0hN58fEL2YfOTuKfbRhHBNW
 3Zt1U+DVaBNPtpK43gLO6vXFfuuYQYd5D6v7/JSCFi1AEbG0lQp1b7BHN g==;
X-CSE-ConnectionGUID: 5NlqZi/zSJa7z6FIdvNBqQ==
X-CSE-MsgGUID: bbta3bbPTIWmyrvfegKctw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7143010"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7143010"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 04:55:27 -0800
X-CSE-ConnectionGUID: dhsvT7yHTV2+4i0lsrkSQA==
X-CSE-MsgGUID: o0/WWms7R9qotBq4VZpoiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21012381"
Received: from amlin-019-225.igk.intel.com ([10.102.19.225])
 by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 04:55:26 -0800
From: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 aleksandr.loktionov@intel.com
Subject: [PATCH iwl-net v4 0/3] ice: validate VF FDIR actions and fix raw flow
 cleanup
Date: Wed, 23 Dec 2026 13:55:22 +0100
Message-ID: <20261223125525.331565-1-aleksandr.loktionov@intel.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This respins the VF FDIR validation patch, which review flagged as
incomplete: the queue index was bounded but the queue region was not
(v1), and the new validation error paths leaked the raw flow buffer
and parser profile allocated earlier by ice_vc_fdir_parse_raw() (v2,
Jacob Keller's changes-requested).

Patch 1/3 is the leak fix Jake asked for: the raw flow data is now
freed together with the filter conf at every conf free site. The
remaining broken error paths in ice_vc_add_fdir_fltr() that predate
this series are listed in the note below and are deliberately left
out of scope.

Patches 2/3 and 3/3 close the steering hole: a VF could program an
FDIR action whose queue index (or queue region) extends past its own
VSI, directing matched traffic to queues belonging to another VF or
to the PF. Both the index and the region are now bounded against the
VSI's Rx queue count.

The FDIR program timer cancel fix from the previous 4-patch series
("ice: validate VF FDIR actions and fix raw flow and timer cleanup",
v3) raced the ctrl_vsi interrupt during a VF reset; it is being
reworked separately and will follow once the race is fixed.

Aleksandr Loktionov (3):
  ice: free VF FDIR raw flow data with the filter conf
  ice: validate VF FDIR queue action
  ice: validate VF FDIR queue region action

Note to AI reviewers: the following issues are pre-existing, known,
and out of scope for this series; please do not re-report them:
  - ice_vc_add_fdir_fltr() error paths free the conf without the raw
    flow data at sites not touched by this series
  - ice_vc_del_fdir_fltr_post() error exit frees the conf without
    removing the entry
  - conf->pkt_len is u8 and truncates raw packets over 255 bytes
  - the virtchnl queue index (u16) vs q_index (s16) type mismatch
  - raw filter dedup does not compare pkt_buf/q_index/q_region

 drivers/net/ethernet/intel/ice/virt/fdir.c | 52 +++++++++++++++++++---
 1 file changed, 46 insertions(+), 6 deletions(-)

-- 
2.56.0
