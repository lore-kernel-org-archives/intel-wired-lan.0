Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECB8606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 12:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=jpFUcO3W;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gSpc7BdU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7A25160AF9;
	Wed, 23 Dec 2026 12:55:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IXVfp80H0s44; Wed, 23 Dec 2026 12:55:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D36A660B04
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798030531;
	b=KVtILcss/k0vcSg/2/LQQq6MqgZwoLkw4SM/l9GKlG87XUV/nVbLiiLzagFBiqOKcFqh
	 ZXPNaJoi5RRdHpqGQULuwQ4NR9/tsN2VF0LE2/Lz1WBhWgVZNazsiNajkYJ28mmuIMoFb
	 kF6Fi2QFo0YbRz0BWykBU8K4n5pqPByBo++QWWFh7Nj21YlO8joI0Gee4pdm4Op32QmVs
	 QJEEzoakWZg9N4Ko04EAUAUJftnNcyr84v2wswtC0uVeBqHe+h3eI1V54b+DG4NU1VsOn
	 C7EIXIDV0fu7lzwU9plNRV1Hdvzv/uIyVrkTVm9og4JKNb5HVrrZ3xlbsdLIEOP3+vw==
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
	bh=Q6/We1T4Yxab6fJqrEV86hQ51I2eUm/YP0ESItBPnfo=;
	b=VkLKD8cbcKvabqnjmLbo8JZA4/eJdl8P7CDAjhH/p9sNiIz6Npf3TCOHAQ6n63aAwjje
	 Blx+VvshxGUyZZAi/9Qg+ISlkFtFMo9Pg7K49ZS8LJNqcEJASVtyy3q9TIRy5KqIaDkuU
	 er55PCLVuoMuCXPMDgAblFmFraA8JurKr+Bb5jJbrDxKLO0uVM8wfGG9iNSWWXriPKFEl
	 HT5YYtPRWif4X3RbVyOHwjYSexmThLxlkcpt/MGt+SfuMGmY1qjjQQtUjqANZGid3MYjM
	 sBGs7qSgG4+VCBKooUvCcLqivzDXb2n6TsJN0eJSRr1/dVcUyL0OEpvOgl4EknI11YQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798030531;
	bh=Q6/We1T4Yxab6fJqrEV86hQ51I2eUm/YP0ESItBPnfo=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jpFUcO3W5oEI94J/xmkQE587NNWW5pNELLTTiijQTj9dUHpdA6mPUMa+b3DCWbZeN
	 cbsnomp0WGTZT/WJb019Rh6YZgLru/F+AZTFzpA5Q10EipGUfnMw22MMDYoWOX/aKT
	 1nhnxOFvvUjH5zB6tdj3BiT/IlRNbtdrQewmc9inx84YAdwRSKDtolxhanUHodJEaG
	 kFdkN/BKONqyH5jFqzAAl7ebAPWLDprwjuWWaYpzvUza7zWYqdJAiWd5BCmdTwaRd+
	 tkO9clAxcXsdei7QkXp7HJMDHkFlV0XoCCBd4hZerXuqo5yhHTMXpn2yc+tBmAvnkk
	 bK3TkbdegbV2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D36A660B04;
	Wed, 23 Dec 2026 12:55:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E0A6322D
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:55:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D264580F33
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:55:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bgtGrSohqbTr for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 12:55:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 24E5F80EC7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.13;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=gSpc7BdU
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 24E5F80EC7
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 12:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798030529; x=1829566529;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=Q6/We1T4Yxab6fJqrEV86hQ51I2eUm/YP0ESItBPnfo=;
 b=gSpc7BdUSOhxlIGoEnRghj3nLOjwp+j/0XfpW3TA+R+kWQPX+TWlC2s+
 3B3qd4w6bj8Kv10UeJp99gQYLDgA/nTj3W8W7v6q5DuTwQ8ejBhuJEZqB
 XfL3E/Ot8yTFfte81XqonwD2UyOjePui3H5uk7rAe5t7tJGR3CFomzgDR
 KKN8I2UAa1qejzfqnOm/PtNAlgL6+fmfJITU+ST/uXBfdk5rZVl3ki7rY
 WyDmDo9H0AuOoEhkx5qhdpoPEwD5GwmW8Ujib1+dGyGKrf32ZwrZY9uI3
 F3kzamfGrkLnF68Yt97mpqGfBz5hnPnCIstYplgPRQq/I4Q+QfghQCR0Q w==;
X-CSE-ConnectionGUID: rfVgLdklRUm3siy4QFR1OA==
X-CSE-MsgGUID: VQdPix1PRfa3cRfhbCbWOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7143015"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7143015"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 04:55:29 -0800
X-CSE-ConnectionGUID: nB0wJiALSWKXPyh96UzGBQ==
X-CSE-MsgGUID: PhcfGewuQFOGSl1tfJW0ag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21012390"
Received: from amlin-019-225.igk.intel.com ([10.102.19.225])
 by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 04:55:28 -0800
From: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 aleksandr.loktionov@intel.com
Subject: [PATCH iwl-net v4 2/3] ice: validate VF FDIR queue action
Date: Wed, 23 Dec 2026 13:55:24 +0100
Message-ID: <20261223125525.331565-3-aleksandr.loktionov@intel.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_vc_fdir_parse_action() copies the VF supplied queue index straight
into the flow director programming descriptor (QINDEX), which the
hardware interprets relative to the VF's VSI, so a VF can steer
matched packets to queues beyond its own range, i.e. queues belonging
to another VF or to the PF.

For VIRTCHNL_ACTION_QUEUE reject an index that is not below the VSI's
Rx queue count; the rejected action fails the whole add request.

Fixes: 0ce332fd62f6 ("ice: Add FDIR pattern action parser for VF")
Signed-off-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
---
 drivers/net/ethernet/intel/ice/virt/fdir.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/virt/fdir.c b/drivers/net/ethernet/intel/ice/virt/fdir.c
index b6e3097..f3af7de 100644
--- a/drivers/net/ethernet/intel/ice/virt/fdir.c
+++ b/drivers/net/ethernet/intel/ice/virt/fdir.c
@@ -1151,6 +1151,7 @@ ice_vc_fdir_parse_action(struct ice_vf *vf, struct virtchnl_fdir_add *fltr,
 	struct virtchnl_filter_action_set *as = &fltr->rule_cfg.action_set;
 	struct ice_ntuple_fltr *input = &conf->input;
 	struct device *dev = ice_pf_to_dev(vf->pf);
+	struct ice_vsi *vsi;
 	u32 dest_num = 0;
 	u32 mark_num = 0;
 	int i;
@@ -1161,6 +1162,10 @@ ice_vc_fdir_parse_action(struct ice_vf *vf, struct virtchnl_fdir_add *fltr,
 		return -EINVAL;
 	}
 
+	vsi = ice_get_vf_vsi(vf);
+	if (!vsi)
+		return -EINVAL;
+
 	for (i = 0; i < as->count; i++) {
 		struct virtchnl_filter_action *action = &as->actions[i];
 
@@ -1175,6 +1180,13 @@ ice_vc_fdir_parse_action(struct ice_vf *vf, struct virtchnl_fdir_add *fltr,
 			break;
 		case VIRTCHNL_ACTION_QUEUE:
 			dest_num++;
+			if (action->act_conf.queue.index >= vsi->num_rxq) {
+				dev_dbg(dev,
+					"Invalid queue index %u for VF %d\n",
+					action->act_conf.queue.index,
+					vf->vf_id);
+				return -EINVAL;
+			}
 			input->dest_ctl = ICE_FLTR_PRGM_DESC_DEST_DIRECT_PKT_QINDEX;
 			input->q_index = action->act_conf.queue.index;
 			break;
-- 
2.56.0

