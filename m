Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88689606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 01:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=l9oFlcuI;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X/2DTF3j
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 50C6480FA6;
	Sat, 12 Dec 2026 01:37:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z0NTIGyd2nbl; Sat, 12 Dec 2026 01:37:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B41AB80E2A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797039439;
	b=gBAvEQbIyXPgwnikbuIf00xMWBn8uDKVuMxi+Udi4CplyMOAUQGFtTO8uwGInikjtXtk
	 cHf0SK3mJgY39a7+prU9g/YKA9oSNUEtUHkxVzPipN0MOxlxgBoWtf845d+SDqDyL3EXF
	 xBn8KN2FqguV2/mAQtObvST2eamd5wsoMF2GczaebOrclkh1lAcSYbHQnvZAFcfFSfni8
	 B3u92czcBxOMD7fpww5con94mEe3Q6L/bfvpc/9QaQdOx1BjFBYgbaC0hgKq2Vi0n7SW0
	 Xi9l3XO13+kLQ/wwIZxSTKXi5wpFd4EsX3k+Hl1k1cK/pEGvntoRbhAHflWAEhWdIzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797039439;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NfmZDZt/eWkaBNMrpUI39n/AXQIob9nbDOxbeLGoMUs=;
	b=BnhGyUfy39hFxZrS9d03qwG27zFtZ9b1q6Lr+co/5Rm6BESbsYyhkJ+/8qaDmOiuHyda
	 JyXs/Mpokv4+Sv5M0tRkyASmWP3cxtduclKmBgCtrzHg7KRuo5iVPSGabJLWc6TAImF7/
	 qg13vpqUcehcoXG/tG57sGyZoqej8duAWNsJcjY8dCMaXVe+xriNfba4Q05bCHHchwKfd
	 hgJGQ1nSArtuRpMMzS0XnuX5/D+O/l0qqzexMe6OxFmMDK3pffRCTOBo9FStFLwAwKjm3
	 /nI0O25Qtb20LqOXVekMhE/y/cSs1cCCoizaK2GLIzwz6jSQ2iRC3epn7Ht5VekySHQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797039439;
	bh=NfmZDZt/eWkaBNMrpUI39n/AXQIob9nbDOxbeLGoMUs=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l9oFlcuIFqopRV2Tt8h5ly2i6t4GgSrCwdpT4jd0w8rZAylnMKMYfnEc7Bsi73Pxx
	 adfukfiE8LT0Sk/yRJch6ZBQDNZkCs1/UO18GowNmsNINDmJ6NO50vsmfC8L0HoBW4
	 C63yT1aqRz8yCLrL1LoDDV4FB/FMIlF78fuDfEOuWukyn2Z2GF5/PIVZhGubgMYaIU
	 tYSIYI7Kt/+M8NJYN1mIYu6OVlrv6YqP7lYAVcwNregMHKh9/djS3kEM3S8LcgWX9Z
	 V8hxiIpEoH11eoVlS0oEgscrNM4IzzYQBRyRk+KOhwWI8zzm1LMCOy/oQlQgQYkm//
	 ITg74EsCa3Hgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B41AB80E2A;
	Sat, 12 Dec 2026 01:37:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 94583750
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:37:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7AD1340C38
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:37:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9427tThjwaj6 for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 01:37:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1548F40BE6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.12;
 helo=mgamail.intel.com; envelope-from=joshua.a.hay@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=X/2DTF3j
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1548F40BE6
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 01:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797039437; x=1828575437;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=NfmZDZt/eWkaBNMrpUI39n/AXQIob9nbDOxbeLGoMUs=;
 b=X/2DTF3jzkoKpqFUpZSznh/z9UbcD+dL3l1KqbSLCJfTD2zRUbC2tWdo
 P30e7t0WpW70ZKdQjAuwnu3CLQ7QRdOIPWOK24OjnYxieEOUj8bS0fV2r
 jasDVifTuZgPWRO0QLutJ2sSy3FRHaP/x/bc7UKrxdfuIRZCMaKlvBwl3
 mqI61c90E/1QurQ9hoYukxbJN/I3xlsLhGkuzLNhTl7gQnOXjnJD0GpsI
 j4L0/Ih3bMeBP/UUJ407tsNgletbp+sE8GiU1vB0rnJfzopeHlrXaHQ6i
 MG4pGPyyX1lHGwu+PxmkkQlMj2Gt4D39cyyx4KHT+IBqXboY2FMP1BgPX Q==;
X-CSE-ConnectionGUID: O7gRXdm4QfW2s8M6rAhbbg==
X-CSE-MsgGUID: 4aKp1aTNTEWkE7vgMQoyvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5994191"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="5994191"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 17:37:16 -0800
X-CSE-ConnectionGUID: BZvf0TjFQZS8oeUuyzcZ2w==
X-CSE-MsgGUID: Lyh8wFYUTyuh7csuuAAagA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="15814348"
Received: from dcskidmo-m40-v2.jf.intel.com ([10.166.80.33])
 by orviesa004.jf.intel.com with ESMTP; 11 Dec 2026 17:37:16 -0800
From: Joshua Hay <joshua.a.hay@intel.com>
To: intel-wired-lan@lists.osuosl.org
Subject: [PATCH iwl-net v3 1/2] idpf: bump req minimum vectors and fail
 gracefully if not available
Date: Fri, 11 Dec 2026 17:35:26 -0800
Message-ID: <20261212013527.758496-2-joshua.a.hay@intel.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261212013527.758496-1-joshua.a.hay@intel.com>
References: <20261212013527.758496-1-joshua.a.hay@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the addition of the of the NOIRQ reserved vector, each vport
actually needs a minimum of 2 queue vectors. Otherwise, the
IDPF_RESERVED_VECS can steal the one reserved vector, resulting in
num_q_vectors = 0 and an eventual divide-by-zero during interrupt
allocation. This is triggered when the vector pool is exhausted before
the next interface is brought up, e.g. if the first vport requests N
number of queues/vectors where N >= num_allocated_vectors provided by
the control plane.

Fail the vector distribution if we cannot get a minimum of 2 vectors.
Propagate that error to the callers so we fail gracefully, i.e. fail
vport_init|alloc, and do not attempt to reopen after a Q_CHANGE soft
reset failure.

When RDMA is enabled, fall back to its minimum vector allocation if
the original reservation would leave too few LAN vectors. This prevents
the available vector count from underflowing and the vector stack from
starting past its end.

Fixes: a0c60b07904c2 ("idpf: add support for nointerrupt queues")
Signed-off-by: Joshua Hay <joshua.a.hay@intel.com>
Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
Reviewed-by: Madhu Chittim <madhu.chittim@intel.com>
---
 drivers/net/ethernet/intel/idpf/idpf_lib.c      | 16 +++++++++++-----
 drivers/net/ethernet/intel/idpf/idpf_txrx.h     |  2 +-
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c | 16 ++++++++++++++--
 3 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index f0ebc0f18620..a972c7f72f3a 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -276,7 +276,7 @@ int idpf_req_rel_vector_indexes(struct idpf_adapter *adapter,
 		 * default pool of the stack, use them for default vports
 		 */
 		j = vec_info->index * IDPF_MIN_Q_VEC + IDPF_MBX_Q_VEC;
-		for (i = 0; i < IDPF_MIN_Q_VEC; i++) {
+		for (i = 0; i < IDPF_MIN_Q_VEC && num_req_vecs > 0; i++) {
 			q_vector_idxs[num_alloc_vecs++] = stack->vec_idx[j++];
 			num_req_vecs--;
 		}
@@ -354,9 +354,10 @@ int idpf_intr_req(struct idpf_adapter *adapter)
 	}
 
 	if (idpf_is_rdma_cap_ena(adapter)) {
-		if (actual_vecs < total_vecs) {
+		if (actual_vecs < total_vecs ||
+		    actual_vecs - num_rdma_vecs < min_lan_vecs) {
 			dev_warn(&adapter->pdev->dev,
-				 "Warning: %d vectors requested, only %d available. Defaulting to minimum (%d) for RDMA and remaining for LAN.\n",
+				 "%d vectors requested, %d available; defaulting to minimum (%d) for RDMA and remaining for LAN.\n",
 				 total_vecs, actual_vecs, IDPF_MIN_RDMA_VEC);
 			num_rdma_vecs = IDPF_MIN_RDMA_VEC;
 		}
@@ -2120,8 +2121,13 @@ int idpf_initiate_soft_reset(struct idpf_vport *vport,
 	 */
 	memcpy(vport, new_vport, offsetof(struct idpf_vport, link_up));
 
-	if (reset_cause == IDPF_SR_Q_CHANGE)
-		idpf_vport_alloc_vec_indexes(vport, &vport->dflt_qv_rsrc);
+	if (reset_cause == IDPF_SR_Q_CHANGE) {
+		err = idpf_vport_alloc_vec_indexes(vport,
+						   &vport->dflt_qv_rsrc);
+		if (err)
+			/* Do not attempt to reopen */
+			goto free_vport;
+	}
 
 	err = idpf_set_real_num_queues(vport);
 	if (err)
diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.h b/drivers/net/ethernet/intel/idpf/idpf_txrx.h
index fe0c913f9bb9..ac243a62d8d8 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.h
@@ -58,7 +58,7 @@
 
 /* Default vector sharing */
 #define IDPF_MBX_Q_VEC		1
-#define IDPF_MIN_Q_VEC		1
+#define IDPF_MIN_Q_VEC		2
 #define IDPF_MIN_RDMA_VEC	2
 /* Data vector for NOIRQ queues */
 #define IDPF_RESERVED_VECS			1
diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index 7b230d41e3d3..d78dd78c4797 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -3359,9 +3359,14 @@ int idpf_vport_alloc_vec_indexes(struct idpf_vport *vport,
 	num_alloc_vecs = idpf_req_rel_vector_indexes(vport->adapter,
 						     rsrc->q_vector_idxs,
 						     &vec_info);
-	if (num_alloc_vecs <= 0) {
+	if (num_alloc_vecs <= IDPF_RESERVED_VECS) {
 		dev_err(&vport->adapter->pdev->dev, "Vector distribution failed: %d\n",
 			num_alloc_vecs);
+		vec_info.num_req_vecs = 0;
+		vec_info.num_curr_vecs = num_alloc_vecs;
+		idpf_req_rel_vector_indexes(vport->adapter, rsrc->q_vector_idxs,
+					    &vec_info);
+		rsrc->num_q_vectors = 0;
 		return -EINVAL;
 	}
 
@@ -3424,7 +3429,9 @@ int idpf_vport_init(struct idpf_vport *vport, struct idpf_vport_max_q *max_q)
 	idpf_vport_init_num_qs(vport, vport_msg, rsrc);
 	idpf_vport_calc_num_q_desc(vport, rsrc);
 	idpf_vport_calc_num_q_groups(rsrc);
-	idpf_vport_alloc_vec_indexes(vport, rsrc);
+	err = idpf_vport_alloc_vec_indexes(vport, rsrc);
+	if (err)
+		goto free_qreg_chunks;
 
 	vport->crc_enable = adapter->crc_enable;
 
@@ -3442,6 +3449,11 @@ int idpf_vport_init(struct idpf_vport *vport, struct idpf_vport_max_q *max_q)
 	INIT_WORK(&vport->tstamp_task, idpf_tstamp_task);
 
 	return 0;
+
+free_qreg_chunks:
+	idpf_vport_deinit_queue_reg_chunks(vport_config);
+
+	return err;
 }
 
 /**
-- 
2.49.0

