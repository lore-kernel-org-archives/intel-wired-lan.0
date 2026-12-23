Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FD1606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 12:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=2QS8RwKh;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EPySp3VO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A549680EC7;
	Wed, 23 Dec 2026 12:55:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yoTDVNn5Q-eY; Wed, 23 Dec 2026 12:55:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 06E2280F33
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798030531;
	b=evCFD8vFO7hw4m252fFvYvmH501jtiTQdPj9DF/v175+Lg/MjP5uMjq32D5Wv4MmJugG
	 YzPXe/XnKrj9LpoPQ+z9e8tKs25YMOJwTGNti8eyr4oTbYsOyhREIkSteF6uUqqajbRD5
	 BTSGn4F2wy3yfEcXWeAJVW1yfH7u1v7/d4F/LE9TExRpupMAFlBlfARaazURN+b81W4G6
	 l9fuh7zvFdn1JlkDSAAet5lCpHIAmSOLhRhwbpc0OBfczx/HfLe3KuT3eskkDBIWljs4A
	 LcabqewjFn3lDzhk9rDh5lLeosARyuv/zRCLfwwhDF1wTz+Ea9x8RUpVSrBkGGcEPBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798030531;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dK1Qy5Z1q7FTLF+KD7OX2G0dt/e5ZcNPEfn3g0WWBG8=;
	b=OpP+10uSFPG0GDsVEwbe+j+ykIBa78/o0WvznPE4BivWOLaKSCOj25kL/0AS3ZXt10L2
	 RugB1+syWH6vB5m8PghCW3goL3HvZhSOk76dT44eodJNCZwY/+0/+SfcHTz1N8kaSYldb
	 yAIYB1k5oDwhgJnBs+WGhEiaxURtCIe/5n67lpsaBY9M4U+YMtAOrDI0TMXtpODWBTNay
	 rXlsXJlbXDyPYTzD37A7k42AA5QWvBPMdD7BVuxbBMxllWpnlpqj70seHi1zO5SQFnp0s
	 M/L/5v9ZDZIH/41vSO2yh+00M/ILVfe6V0uRcBX3UnW/pXD/HcNizgqz7JgnVMfINpQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EPySp3VO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798030531;
	bh=dK1Qy5Z1q7FTLF+KD7OX2G0dt/e5ZcNPEfn3g0WWBG8=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=2QS8RwKhVUZnNpNDUtC9C6YNM+fKG1VIKsZk4YV57LCtUrIAhSRYI/XaB3MZqERLH
	 YNFH46eodjITcqJM9Nj2wUtMrPKQd6R9HU539HHnVZJvw84T4jI6d2hjqZmMP4ik+J
	 bzTG/hil4fH8+9Z7aF/04H3qDl2faur9zZOPOZ7iV249oWRep4scB9yT7fPvboN4z/
	 KYkpCQKfqTRj5NwYQkKX2Tk/yXaOd/0LAR37yoGyuKF8bVgPQrvRoeHEpg+WCNUK5b
	 q2MfyhppPegL3kNQj2jEygOT2N1mGSkodVp6N7D5MB7IEhRMF8h6h73lM7QsuhDSbe
	 z6BVdFh6vZMrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 06E2280F33;
	Wed, 23 Dec 2026 12:55:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A86B22D
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:55:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E49B280F33
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:55:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LzuICZZmN4aY for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 12:55:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1B8CD80EC7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.13;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=EPySp3VO
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1B8CD80EC7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:55:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798030528; x=1829566528;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=dK1Qy5Z1q7FTLF+KD7OX2G0dt/e5ZcNPEfn3g0WWBG8=;
 b=EPySp3VOKLBSwT+ae5GUJlCYyLzjYV3xmoSUanFrXfYRVW+5OhhyA42v
 tcEDnfkE02lYQoo3orM8WXCFOp7E714aFx+qTGSgcH0TfVxvefECwT2yO
 QHd7KC960xCfUOVh5xMfW8HtrbE3dbE/GhKOY+VuwKU/7RwslWUmCQB50
 3+nP690IsJ6kHKtKribs+XaJ1i20+xa4snZoXYC/TsxW0+YrFHotgTkGk
 30uKsQgA200ANwp+8pj5MX/SE8w3IqvV3Eyokn13Ce7iwACB4YLSNDKYr
 bsrxjG+OEMWf0j+2x/03e/d5mOLPO7x6vkxdHQe7J1sgLXK4Wl1Ts+8Gi w==;
X-CSE-ConnectionGUID: 6vJyTFD1Sf2lY8AUo6rNHw==
X-CSE-MsgGUID: NnBACxfdQg+T3uhvsnV0Pg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7143012"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7143012"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 04:55:28 -0800
X-CSE-ConnectionGUID: sWhiLVFJSECxvgf1vZTfLQ==
X-CSE-MsgGUID: i9EDcGedRL+dgEEuL6fPfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21012385"
Received: from amlin-019-225.igk.intel.com ([10.102.19.225])
 by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 04:55:27 -0800
From: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 aleksandr.loktionov@intel.com
Subject: [PATCH iwl-net v4 1/3] ice: free VF FDIR raw flow data with the
 filter conf
Date: Wed, 23 Dec 2026 13:55:23 +0100
Message-ID: <20261223125525.331565-2-aleksandr.loktionov@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261223125525.331565-1-aleksandr.loktionov@intel.com>
References: <20261223125525.331565-1-aleksandr.loktionov@intel.com>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_vc_fdir_parse_raw() stores the raw flow buffer and the parser
profile in the filter conf, but the conf is freed in several
places without releasing those allocations.

Free conf->pkt_buf and conf->prof together with the conf in
ice_vc_fdir_free_conf() and use it in every place that frees a
filter conf.

Fixes: 99f419df8a5c ("ice: enable FDIR filters from raw binary patterns for VFs")
Signed-off-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
---
 drivers/net/ethernet/intel/ice/virt/fdir.c | 29 +++++++++++++++++-----
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/virt/fdir.c b/drivers/net/ethernet/intel/ice/virt/fdir.c
index aeddb91..b6e3097 100644
--- a/drivers/net/ethernet/intel/ice/virt/fdir.c
+++ b/drivers/net/ethernet/intel/ice/virt/fdir.c
@@ -898,6 +898,7 @@ ice_vc_fdir_parse_raw(struct ice_vf *vf,
 
 err_parser_profile_init:
 	kfree(conf->prof);
+	conf->prof = NULL;
 err_parser_destroy:
 	ice_parser_destroy(psr);
 err_mem_alloc:
@@ -1358,6 +1359,22 @@ ice_vc_fdir_lookup_entry(struct ice_vf *vf, u32 id)
 	return idr_find(&vf->fdir.fdir_rule_idr, id);
 }
 
+/**
+ * ice_vc_fdir_free_conf - free a FDIR filter conf and its raw flow data
+ * @dev: pointer to the device
+ * @conf: FDIR configuration for each filter
+ *
+ * conf->pkt_buf and conf->prof are only set for raw (parser) filters by
+ * ice_vc_fdir_parse_raw(); kfree(NULL) is a no-op for the other filters.
+ */
+static void
+ice_vc_fdir_free_conf(struct device *dev, struct virtchnl_fdir_fltr_conf *conf)
+{
+	kfree(conf->pkt_buf);
+	kfree(conf->prof);
+	devm_kfree(dev, conf);
+}
+
 /**
  * ice_vc_fdir_flush_entry - remove all FDIR conf entry
  * @vf: pointer to the VF info
@@ -1371,7 +1388,7 @@ static void ice_vc_fdir_flush_entry(struct ice_vf *vf)
 				 &vf->fdir.fdir_rule_list, fltr_node) {
 		conf = to_fltr_conf_from_desc(desc);
 		list_del(&desc->fltr_node);
-		devm_kfree(ice_pf_to_dev(vf->pf), conf);
+		ice_vc_fdir_free_conf(ice_pf_to_dev(vf->pf), conf);
 	}
 }
 
@@ -1718,7 +1735,7 @@ ice_vc_add_fdir_fltr_post(struct ice_vf *vf, struct ice_vf_fdir_ctx *ctx,
 	if (resp)
 		resp->status = status;
 	ice_vc_fdir_remove_entry(vf, conf, conf->flow_id);
-	devm_kfree(dev, conf);
+	ice_vc_fdir_free_conf(dev, conf);
 
 	ret = ice_vc_send_msg_to_vf(vf, ctx->v_opcode, v_ret,
 				    (u8 *)resp, len);
@@ -1777,14 +1794,14 @@ ice_vc_del_fdir_fltr_post(struct ice_vf *vf, struct ice_vf_fdir_ctx *ctx,
 		vf->vf_id, conf->flow_id,
 		(ctx->v_opcode == VIRTCHNL_OP_ADD_FDIR_FILTER) ?
 		"add" : "del");
-	devm_kfree(dev, conf);
+	ice_vc_fdir_free_conf(dev, conf);
 	return ret;
 
 err_exit:
 	if (resp)
 		resp->status = status;
 	if (success)
-		devm_kfree(dev, conf);
+		ice_vc_fdir_free_conf(dev, conf);
 
 	ret = ice_vc_send_msg_to_vf(vf, ctx->v_opcode, v_ret,
 				    (u8 *)resp, len);
@@ -2152,7 +2169,7 @@ int ice_vc_add_fdir_fltr(struct ice_vf *vf, u8 *msg)
 	if (fltr->validate_only) {
 		v_ret = VIRTCHNL_STATUS_SUCCESS;
 		stat->status = VIRTCHNL_FDIR_SUCCESS;
-		devm_kfree(dev, conf);
+		ice_vc_fdir_free_conf(dev, conf);
 		ret = ice_vc_send_msg_to_vf(vf, VIRTCHNL_OP_ADD_FDIR_FILTER,
 					    v_ret, (u8 *)stat, len);
 		goto exit;
@@ -2219,7 +2236,7 @@ int ice_vc_add_fdir_fltr(struct ice_vf *vf, u8 *msg)
 err_rem_entry:
 	ice_vc_fdir_remove_entry(vf, conf, conf->flow_id);
 err_free_conf:
-	devm_kfree(dev, conf);
+	ice_vc_fdir_free_conf(dev, conf);
 err_exit:
 	ret = ice_vc_send_msg_to_vf(vf, VIRTCHNL_OP_ADD_FDIR_FILTER, v_ret,
 				    (u8 *)stat, len);
-- 
2.56.0

