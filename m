Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99224606A338
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=s+jHK17J;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XV/Yy6N/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7CB1C81F74;
	Tue, 15 Dec 2026 19:15:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XD58R3hxpLCh; Tue, 15 Dec 2026 19:15:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 249F181EE8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797362147;
	b=a7S2SXDemE+wAqnV7g/c5eCrvVHg6uuOb090OYIJNge5ch0mltQ8RbIaDoTiZjh3O0DK
	 7Nto1VSwQUxFBsfQFv8fWoHpA3wIAJye+4DY2vnHkxlj1jM12d4EFK2bK1nTcmwNjSAdN
	 J1oj8HrjNiXiw6AK9yoGOqKb2mMpRHx3AGsZjjeikRRavMKJJ0mwol5o/cd+dbCCMpsuM
	 uDlUZeW6D57KTX2wYC3SmiapgWJG6TpKsqa+4Oj9ARcioSAEqszNtlsHqJYn3wfr0HxMy
	 h7onDRDvOIWgiXbnlJanBI9YCGmGq6ERw9goDn9a1agJCwzoKzPdeo7bePxb9plCUBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362147;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4MED+wOEERa2RfklFBTMjFkg9qMJLp4eQyGxAjScCPE=;
	b=LffUeuILhbXuayfJ5LLBGzSv4nMfGp8kjeSBVjW9uHz/qlhk1DW4i+I6MHTdGPle6H0Z
	 Buf8nil5eI3Ed3st27b0K0p49KXgYb5KPK6+U4Av4Zt6UpS1wezC/3RGmk88aDcu3UY+w
	 sxnLWijuT0I33J+S5sRy9vPR0VT7vMsH1k8yaNqyfPrZXMgKYusbmQPNfIynQeXM2wkEg
	 HbMUv+e4gdx4RfyTwL+Al477Ju4CxkEYCAg6wkS/hskPdTOQm9AUH97np19c74hLXhhOr
	 +LimUiAdZ8l49u9b/YJoMc62zeSjNRXMFE1MuK/sVX8W9BGQJC3iBlF2f49OsbElptA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797362147;
	bh=4MED+wOEERa2RfklFBTMjFkg9qMJLp4eQyGxAjScCPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s+jHK17JDSI6KWFINRLmFu65SPGZ4WyFx/2TxYK//b1PesnBh/8sEvuFFlN8u/Z20
	 3bD+RuHaTk6YhU9tROreNRpZkqse8wG7+EOCcHfwsrYnJtpQBbs77FzPQG6CQzDtCf
	 sEZ9gG7lPi9qWY4EdnMHxOsFwuA2t8YnfPGJt5vAAe554mdjki0HAdjj/5znMTX+Fj
	 NMqZMdFe67lBMv+2sEVvQ9egXRYGj3yvVVzbKdDjbXJIrAqeokOFAC+qqlEBnma3vT
	 pNetBgRx7CzT6HvqciHQKSr5aX4CK+NuNHLKlBxqXRj90PZPBWLmEcCgaA6wGSinFN
	 LfN/mIpEsEBjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 249F181EE8;
	Tue, 15 Dec 2026 19:15:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AE7C11BF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A05B040B5C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e8OPGFp-aogK for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:15:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E22A040652
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.15;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=XV/Yy6N/
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E22A040652
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797362142; x=1828898142;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=4MED+wOEERa2RfklFBTMjFkg9qMJLp4eQyGxAjScCPE=;
 b=XV/Yy6N/KmVxzOG+LNfTArCE/xCJhy4waZVVj+aUSJxVNuv/NHXzXRBG
 KhqHvFlDTHVSCVVPunztuCM08n2r/3U/JOG5QngfpUP4IudKYI4HlQ139
 xTvmZlt6c+gmHVNSOzFbc1YsyGLLVMrUBBltjkmBOanfCPx52UWJnhHiM
 vueLZlLJjJwXhvjMxRJzOvA2HPNdiFH7qX5xF42Oszi5crSjvCm4cMQE3
 K9Uod41wT8eLZxwfV57RRSKiZyIUnsQ9Emgm6WBGskawyk9zqr6qN1noX
 o2GoTqss2uSR+qptsNca+ac8Q/jYSic/7I0UWR9g9cypHQTNlgKQQnQom w==;
X-CSE-ConnectionGUID: zBJQPsurTkq7FUcmIgfpiQ==
X-CSE-MsgGUID: KlZwi7DySY+vdmBbbrCBtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6445661"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6445661"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:15:41 -0800
X-CSE-ConnectionGUID: Rz4Ovh0QTli41Cp1X88Opg==
X-CSE-MsgGUID: 3xg3bG1wQMKoCx0zX63R9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17319095"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 11:15:39 -0800
Received: from mystra-4.igk.intel.com (mystra-4.igk.intel.com [10.123.220.40])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id A587D32EB5;
 Tue, 15 Dec 2026 19:15:38 +0000 (GMT)
From: Marcin Szycik <marcin.szycik@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Marcin Szycik <marcin.szycik@linux.intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Rinitha S <sx.rinitha@intel.com>
Subject: [PATCH iwl-next v6 12/13] ice: re-introduce ice_dealloc_flow_entry()
 helper
Date: Tue, 15 Dec 2026 20:15:28 +0100
Message-ID: <20261215191529.23032-13-marcin.szycik@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_flow_rem_entry_sync(), ice_flow_acl_add_scen_entry_sync(),
ice_flow_add_entry() and ice_flow_free_prof_entries() each open-code
the same four-call free sequence for struct ice_flow_entry.
Re-introduce ice_dealloc_flow_entry(), which was removed in commit
ad667d626825 ("ice: remove null checks before devm_kfree() calls"), to
deduplicate them.

Unlike the removed helper, which freed entry->entry and the entry
itself via devm_kfree(), the re-introduced one frees entry->entry and
acts via kfree(), matching how they are now allocated. This is a pure
refactor with no functional change.

The helper only frees the entry's own SW-side allocations. It does
not touch the flow profile or scenario the entry was part of;
callers remain responsible for unlinking the entry from those first.

Signed-off-by: Marcin Szycik <marcin.szycik@linux.intel.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Tested-by: Rinitha S <sx.rinitha@intel.com> (A Contingent worker at Intel)
---
 drivers/net/ethernet/intel/ice/ice_flow.c | 40 ++++++++++++++---------
 1 file changed, 25 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethernet/intel/ice/ice_flow.c
index 4071ecb30007..9b55f62a78a2 100644
--- a/drivers/net/ethernet/intel/ice/ice_flow.c
+++ b/drivers/net/ethernet/intel/ice/ice_flow.c
@@ -1573,6 +1573,26 @@ ice_flow_find_prof_id(struct ice_hw *hw, enum ice_block blk, u64 prof_id)
 	return NULL;
 }
 
+/**
+ * ice_dealloc_flow_entry - Deallocate flow entry memory
+ * @hw: pointer to the HW struct
+ * @entry: flow entry to be removed
+ *
+ * Frees @entry's own SW-side allocations and @entry itself. Does not
+ * touch the flow profile or scenario @entry was part of; callers are
+ * responsible for unlinking @entry from those first.
+ */
+static void
+ice_dealloc_flow_entry(struct ice_hw *hw, struct ice_flow_entry *entry)
+{
+	if (!entry)
+		return;
+
+	kfree(entry->entry);
+	kfree(entry->acts);
+	devm_kfree(ice_hw_to_dev(hw), entry);
+}
+
 /**
  * ice_flow_get_hw_prof - return the HW profile for a specific profile ID handle
  * @hw: pointer to the HW struct
@@ -1807,10 +1827,7 @@ static int ice_flow_rem_entry_sync(struct ice_hw *hw, enum ice_block blk,
 	}
 
 	list_del(&entry->l_entry);
-
-	kfree(entry->entry);
-	kfree(entry->acts);
-	devm_kfree(ice_hw_to_dev(hw), entry);
+	ice_dealloc_flow_entry(hw, entry);
 
 	return 0;
 }
@@ -2812,9 +2829,7 @@ static int ice_flow_acl_add_scen_entry_sync(struct ice_hw *hw,
 		 * handle remains valid for deletion.
 		 */
 		exist->id = e->id;
-		kfree(e->entry);
-		kfree(e->acts);
-		devm_kfree(ice_hw_to_dev(hw), e);
+		ice_dealloc_flow_entry(hw, e);
 		*entry = exist;
 	}
 out:
@@ -2947,11 +2962,8 @@ int ice_flow_add_entry(struct ice_hw *hw, enum ice_block blk, u64 prof_id,
 out_unlock:
 	mutex_unlock(&hw->fl_profs_locks[blk]);
 
-	if (status && e) {
-		kfree(e->entry);
-		kfree(e->acts);
-		devm_kfree(ice_hw_to_dev(hw), e);
-	}
+	if (status && e)
+		ice_dealloc_flow_entry(hw, e);
 
 	return status;
 }
@@ -3065,9 +3077,7 @@ void ice_flow_free_prof_entries(struct ice_hw *hw, struct ice_flow_prof *prof)
 	mutex_lock(&prof->entries_lock);
 	list_for_each_entry_safe(e, t, &prof->entries, l_entry) {
 		list_del(&e->l_entry);
-		kfree(e->entry);
-		kfree(e->acts);
-		devm_kfree(ice_hw_to_dev(hw), e);
+		ice_dealloc_flow_entry(hw, e);
 	}
 	mutex_unlock(&prof->entries_lock);
 }
-- 
2.56.1

