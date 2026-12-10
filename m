Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59453606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 11:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Ymj5bd9x;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WsoM95Y1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3BD8481FBC;
	Thu, 10 Dec 2026 11:14:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zFZWW74SymiQ; Thu, 10 Dec 2026 11:14:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 674BD81F90
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901279;
	b=IlA6/I8vsAqepWYXJsT10gjA7kefw6k9B2EocNG1PDPCKfc533xp9tYMTdGNQ1kdRJrH
	 nyPotA6zVhr/7VEvPU8a38qLVnoAKkIWtRGJPAZXYTowAR9B09NOe5Xyaf2Id9JcOnzV1
	 4WNz1qXwlf96uoPPNfUfhwI9OopqF83D/hKVhzsPp/ErKmQoUnaL3rZpmBa+1Mtb0ooT5
	 OS0+P9MQyXxJZGV6cLMBsAyqZsXX7gZF0kf3ub4Hsrhg9wGj/0/rk7LszStZdnhdVLAzl
	 9wrtK+NEwmKBGuvKxRMhn04CpMjZh8TO2eWdd5vvNS9HhIzbfSsrxv+M29iXSQUq/YA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901279;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LY9225/1XfUj9um8D6gKTeRLLyinpRVaXDiLVZhpv4U=;
	b=sY/FHecbMxZXbfCwk70aWRneAjxzbAoSBQKANAtAG8LMg4LkpcErdRKsifzFzEMgEEPp
	 +y4MecsqDmIRAAEqbWwWrZMQRs9a/NJOehpQM0J0oHLBBl7hWuvHENc/K/DWMDFB+hG19
	 KQlY2IMXlgaKQx8QnOjopyaPK/VKmRxst62PSAkybhwSso3eizsNf/u0oPWLUGEOrgGzU
	 DMmf91pKVJOvn+UIgNbiXJYb6rDmJFi3ymxl7qg/vjZ0W+PCglmmYDMia97vRjwQbuvVG
	 oZ1DX7gGNgfKGpVK7XaEvC+mozLSbU+3sUIc9gLk7IlOz0U1NZOD5euMgXOmaSVFbgg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796901279;
	bh=LY9225/1XfUj9um8D6gKTeRLLyinpRVaXDiLVZhpv4U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ymj5bd9xKFtWojZPFEMIsp+D46uMCJiEgzUWwHZNxPSTiws3zCEdaCrB2ubRcJf/O
	 o1HmUkN2cgd4vj3FKcOPg8b1tL2ZKdzoFFkYHCZVQDW34v2f/PAuJWdE4pVKT5/Wkb
	 IIopQYEGQ69PNC6u7fLdLaRfmtHNnrmqOu06F5NyDgeTXyRBFAtQy8FEZtcx462BMP
	 U2XFcOH0sm2kKA6UPWBGlRxCWvISPbq2tBH6UbFvV7UJqURrhLQD+Rg94SWz1Ysb7M
	 U1D4RcD2NhmMdmU/hNllnr2HYhfvbhySe2ERY+qF107G5iCBFuncX9wk+eXdzdxZhE
	 dtw8tA0uHzcEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 674BD81F90;
	Thu, 10 Dec 2026 11:14:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 011F1372
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:14:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E72F140071
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:14:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IvW6gvxySdI7 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 11:14:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1F3354060D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.12
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=192.198.163.12;
 helo=mgamail.intel.com; envelope-from=martyna.szapar-mudlaw@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=WsoM95Y1
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1F3354060D
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796901278; x=1828437278;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=LY9225/1XfUj9um8D6gKTeRLLyinpRVaXDiLVZhpv4U=;
 b=WsoM95Y1ktNVpKln25pk0mD27owazS7bOySXDwEHcboW2uthzlKy+mtq
 y7BjnILqSoz/dam3WHEoNQ+mEwDowa/2k0f1xQGJIfPnYk0mquySzYPFZ
 601uOdOYPtPaBxBbklRhTKPT8C5DgiMjvZhFfwYPV+FEt7yCzg1qUMXwh
 AFN5JBwOzWMkpXliFtSF+Hj5VutyzOHNqQXsJn7adQIzM6XJ9GUim3IOW
 D9HQY9sCYOI2ffYyAiVDsQpxJYDk1FnkJJRS4yOrilfNS+KfBORvAYavI
 cPEQhXJScuASMn0AD0hsQo5ndlp78gg2BUthuYORXRx/32zZNCKWEIsMZ Q==;
X-CSE-ConnectionGUID: J5v0XCNZREKT7TP0cZTFaA==
X-CSE-MsgGUID: ZSE3y1ufR9Cui05jAPAMhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5795527"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5795527"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:14:37 -0800
X-CSE-ConnectionGUID: OmVFixYPS+uxN3jiQxIzuw==
X-CSE-MsgGUID: jGrdhG+OTxGXhc//1oMFhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15360514"
Received: from enterprise.igk.intel.com ([10.102.20.175])
 by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 03:14:35 -0800
From: Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
 Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH iwl-net 2/2] i40e: fix info leak of uninitialized stack memory
 to VFs
Date: Thu, 10 Dec 2026 12:14:10 +0100
Message-ID: <20261210111410.213138-3-martyna.szapar-mudlaw@linux.intel.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
References: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several places build a struct virtchnl_pf_event on the stack and send the
whole structure to the VF(s) over the mailbox without fully initializing
it:

- i40e_vc_notify_reset() and i40e_vc_notify_vf_reset() only set the
  event and severity fields, leaving the 8-byte event_data union
  uninitialized.
- i40e_vc_notify_vf_link_state() and i40e_ndo_set_vf_link_state() fill
  only link_speed and link_status, leaving the trailing pad bytes of
  link_event/link_event_adv uninitialized.

As a result, uninitialized PF kernel stack memory is disclosed to the
(possibly untrusted) VFs.

Zero-initialize the structure in all these places so no stale stack data
reaches the VFs.

Fixes: 5c3c48ac6bf5 ("i40e: implement virtual device interface")
Fixes: 588aefa081cb ("i40e: support VF link state ndo")
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>
---
 drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index da1f1a9c4124..708933cde711 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -109,7 +109,7 @@ static void i40e_set_vf_link_state(struct i40e_vf *vf,
  **/
 static void i40e_vc_notify_vf_link_state(struct i40e_vf *vf)
 {
-	struct virtchnl_pf_event pfe;
+	struct virtchnl_pf_event pfe = {};
 	struct i40e_pf *pf = vf->pf;
 	struct i40e_hw *hw = &pf->hw;
 	struct i40e_link_status *ls = &pf->hw.phy.link_info;
@@ -146,7 +146,7 @@ void i40e_vc_notify_link_state(struct i40e_pf *pf)
  **/
 void i40e_vc_notify_reset(struct i40e_pf *pf)
 {
-	struct virtchnl_pf_event pfe;
+	struct virtchnl_pf_event pfe = {};
 
 	pfe.event = VIRTCHNL_EVENT_RESET_IMPENDING;
 	pfe.severity = PF_EVENT_SEVERITY_CERTAIN_DOOM;
@@ -188,7 +188,7 @@ void i40e_restore_all_vfs_msi_state(struct pci_dev *pdev)
  **/
 void i40e_vc_notify_vf_reset(struct i40e_vf *vf)
 {
-	struct virtchnl_pf_event pfe;
+	struct virtchnl_pf_event pfe = {};
 	int abs_vf_id;
 
 	/* validate the request */
@@ -4800,7 +4800,7 @@ int i40e_ndo_set_vf_link_state(struct net_device *netdev, int vf_id, int link)
 	struct i40e_netdev_priv *np = netdev_priv(netdev);
 	struct i40e_pf *pf = np->vsi->back;
 	struct i40e_link_status *ls = &pf->hw.phy.link_info;
-	struct virtchnl_pf_event pfe;
+	struct virtchnl_pf_event pfe = {};
 	struct i40e_hw *hw = &pf->hw;
 	struct i40e_vsi *vsi;
 	unsigned long q_map;
-- 
2.47.0

