Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D0E606A31C
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 19:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FJ40yAN0;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XbdcD8Bq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E90980CDE;
	Mon,  7 Dec 2026 19:45:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jBC0exrzFKw9; Mon,  7 Dec 2026 19:45:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8E76580DB5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796672757;
	b=lq37HcB0tXpiP/uIODwgzSlWj8afhLdZbGEcGYzyVBONWSiwgkW28vVQvws1gZ0MqcQP
	 EMcNsjKgcKCu9qjR91kNZvJKUDKfSKgZ7+TZth07iGJnJqFmJKCmeoay+4oHC05aQmHu9
	 zhRBQb8CvClrjB330Cd7VwlSOaNenZjv/65BqolZ8CZS8Cd8th9leLbCYZY/6qpK8mO+O
	 UYoafBsnHYJUUvF5MlwK0v2KDmD5KAgeGgt8IGjT9zkGNEv0gIsi/wFPbtL8QcpkHDjGF
	 /ZMOHr4KyfQ1/0MyaHFKrN4dIKIckIzNOHj3hYsyMJKAnP2mRzeq7jywPXi/x5pzZUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796672757;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=luz8NK2POzcCwxAN1+fB/qnRJnbnfMX5U+fZVkYo0x4=;
	b=sToFBU0/TXbCW1X3mW6xiBH0j0lmiaNwtBZ8YTQv0HcYsj7X/sEvqACRxiq+br9hzraY
	 TRLEBiK10m8kXuzzhwB8zG86drDkPpX24DtDOt4xOnOEXHwGI/00sZBWCAly6UV/QdcXN
	 779wftAYUgWVWOan1qGKDEL0JMlBrG0s8jGoYSm5tfIQMgW9vMICPoDwCwr4iecNBjF3I
	 tdNNBXZaGr9nDwDX8s4NrBVptJo37lG44uRBybjGvLvPR0KpBRxLSyv2i0pQrLjspSVz6
	 Z6rcR4EbnI3etjuSqg6L7t00TG3g5jsJderttrRjOUUBhnp/TLc38mmicuVWuauk0VA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796672757;
	bh=luz8NK2POzcCwxAN1+fB/qnRJnbnfMX5U+fZVkYo0x4=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FJ40yAN0sP50l7JzfRbznU+4VC5cxTOAQIcepwgvE+suS5tKK0oe8XLUvjeBuhEwM
	 2RfeYNUONQ3pMTLlqEKddlnzwGkUrsAfpvgElGReAd6iKKpn2k96iB77zehRdiJDbM
	 xtuN/haFiw22A34RDs7qdfRTIDq3AN1QazTfhP8ibRFvewXL+CaSjvSfp6M1Mp4OMk
	 Ql8YMbGjvgOX1er5v2bd7LEMEzI+uzvVfdECO2erw3DjmGigQoZUubpgd19w3tBQfz
	 65FARx4Go+xUHv4lugY8qlS6VfbmuJxbk7l8e0oPQSZpBsFcOVvmXa+d3wpqXUdbw0
	 axQ7f2YttC6dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8E76580DB5;
	Mon,  7 Dec 2026 19:45:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 166E8158
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 19:45:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F0FFF400F1
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 19:45:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oHsSRcHgilwf for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 19:45:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0BA7E40100
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.12
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.12;
 helo=mgamail.intel.com; envelope-from=joshua.a.hay@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=XbdcD8Bq
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0BA7E40100
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 19:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796672755; x=1828208755;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=luz8NK2POzcCwxAN1+fB/qnRJnbnfMX5U+fZVkYo0x4=;
 b=XbdcD8BqLz2Onl7M6etjcTA7EGDUkM24XSlK0gOZHYWcxQ4nobX+T+e8
 nAt/Extg/XOru2dhMSLr+TvcRyMDCH/O0Z8kLerST4dcu5KeMGjIAqs16
 sgpwOs7EhMRWNxjmaaOY20tyUIHPjGAnF8I0ct/OuGV8xesiFRzPls9x+
 jUaqs7QYjgugmwYOAfAbQcgkwtsmkDWUGJ1QL1NCypDOG5FtKEz3aBY9z
 J0ORr1xzdbZK6gKA+OAoZRLcWNKmgEKPyWgUU4adTUJs5N7FAloKpFEpg
 fCypEgukMQQFMBDsV687dhXX+o1bHW6X3wJPum0918wpYOiC1bS3NgZIr A==;
X-CSE-ConnectionGUID: Ohpn2rmeR3iADiZRU8OSvQ==
X-CSE-MsgGUID: iFhAPUzzR7KaGG8X6tUyOw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5499536"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5499536"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:45:54 -0800
X-CSE-ConnectionGUID: 8MD12OSARXy/ZazNH9GhoA==
X-CSE-MsgGUID: 5T7pdkXIQfuaWP2AN+6WFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14839047"
Received: from dcskidmo-m40-v2.jf.intel.com ([10.166.80.33])
 by fmviesa005.fm.intel.com with ESMTP; 07 Dec 2026 11:45:54 -0800
From: Joshua Hay <joshua.a.hay@intel.com>
To: intel-wired-lan@lists.osuosl.org
Subject: [[PATCH iwl-net 1/2] idpf: bump req minimum vectors and fail
 gracefully if not available
Date: Mon,  7 Dec 2026 11:44:10 -0800
Message-ID: <20261207194411.262917-2-joshua.a.hay@intel.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261207194411.262917-1-joshua.a.hay@intel.com>
References: <20261207194411.262917-1-joshua.a.hay@intel.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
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

Fixes: a0c60b07904c2 ("idpf: add support for nointerrupt queues")
Signed-off-by: Joshua Hay <joshua.a.hay@intel.com>
Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
Reviewed-by: Madhu Chittim <madhu.chittim@intel.com>
---
 drivers/net/ethernet/intel/idpf/idpf_lib.c      | 11 ++++++++---
 drivers/net/ethernet/intel/idpf/idpf_txrx.h     |  2 +-
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c | 16 ++++++++++++++--
 3 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index f0ebc0f18620..ffd3569c0ed1 100644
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
@@ -2120,8 +2120,13 @@ int idpf_initiate_soft_reset(struct idpf_vport *vport,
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

