Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A046A606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri, 25 Dec 2026 13:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=K6mkx6o9;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cTZ1Wayc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 830D980E44;
	Fri, 25 Dec 2026 13:45:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7RzF_RAbK2V7; Fri, 25 Dec 2026 13:45:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0992180E3F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798206322;
	b=S2prsszHGZrleVQRwEQ2sr4rcii8ba/KFrhtqoYjnH6Vy698Jg/uaTjL+J65B5YiH1Zx
	 X5+S6EIvyb9YZGw1KpNPA2I+GJW5jCb2QdaL20FbKKyQyRny2F738iLB9ZE8hVWZGSPkv
	 EI1JCSN8W9asd0bWyr28aQrHTw8uXmGf59DhT0AtfUt/A4J/NY1xG2oqUTxxsHX3PBKD6
	 SD+1iztdHVWV3e/IbAjSOb4rLa24iS9BXjy/iJAejE5lKjqt+iYeAxD0MbxYbC1oJDp1m
	 1eHDds9YJwqAO5d1EGReYSXz2jTAUFIUuFiESzQpuRbJx3GQhxzDIMtfjOy+A2a/pjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798206322;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nI4mrmAqluGja+7kUVnbIPYcgrWCNUkq9jwshTUqxGs=;
	b=QyxsQN6ljMc/TINRF3GubvCJYPbsKum3bfquCmQf/dCFaAZREfXL2FiiRGrdTvOPkhrZ
	 bF6L6geIB3FglOqt09mYvPub+42aiKH+TgmxBsBgCW8t/o625iwQ1h+wLEAvwJM/9TpDQ
	 oZ/RpZWij1dIpi/Q0UubjCK4B9xcu/Ga4x0sgFPSFygUKGPFMRMOEC3Dip+9+nN1Um6dR
	 NlTB8dlAWHqZY2JRbPCauNN3yEBpi2hV9tu8/eJp8fkAF2rozElu69KYbNLgf/F+xerqY
	 G9zLrU0bSQl9BGs+/qbGpF2zgkI3MvLAsA+GgIhN/X9afay3wVD++qiL9XDbsUM+ybw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798206322;
	bh=nI4mrmAqluGja+7kUVnbIPYcgrWCNUkq9jwshTUqxGs=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=K6mkx6o9FBE8gYJpAyKthMDppp2G2wr60kKMsL9cXce76cqMHTZ2fAny/8dVt7Tqp
	 LrKnhD/NBic0v5gfjCxtidc8kM1LnX0tUyqkiJwjkqQp2/UK+mFa4g8sxI++rzkHUX
	 xL2MixlnsvvgA3/HqFhY4rX50dbT7wPcmdC8IN1mb7KNBIPqapQFvTksNvDUnoVkRc
	 rgWcqSxME7L8+G6UF4w9VbFY45UsNuTFtbkk+q2QsoH2TgiR51skdPcfw0NYg19mDk
	 Fdb9W3dENK8+x0q5V5FnOe9ToQnMv6SjfzG1U0/5XBaDoS3NNc34zB0qhw3CS8wB4/
	 QGEc/V9ea2/9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0992180E3F;
	Fri, 25 Dec 2026 13:45:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 722E53A4
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 11:14:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 636D6400A9
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 11:14:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hA49iExFc1-0 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 25 Dec 2026 11:14:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 449D94005F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=220.197.31.2
X-Greylist: delayed 249 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 25 Dec 2026 11:14:28 UTC
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=cTZ1Wayc
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=220.197.31.2;
 helo=m16.mail.163.com; envelope-from=shawnq1@163.com; receiver=<UNKNOWN> 
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 449D94005F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 11:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=nI
 4mrmAqluGja+7kUVnbIPYcgrWCNUkq9jwshTUqxGs=; b=cTZ1WayciSp9Ss14vQ
 ZrJJ7a5CmfQrQauqG6EUrp4xWmF9G5CcnyA2UM50LJzMvY+FDiDqMXyOP1FEYtlJ
 wi8g/rWuU9DxFjo2EE/d5wGfhygLmb9QWeIOVdQXMezJPWskq682svu1CFh9W7eX
 1MnuEBr61g4VqpLfAyjNkpwkg=
Received: from shaos-yushu.wingtecher.com (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgA3faRnTi5rjmxYNw--.46192S2;
 Fri, 25 Dec 2026 19:07:20 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: anthony.l.nguyen@intel.com
Cc: przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com,
 aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, Shawn Shao <shawnq1@163.com>
Subject: [PATCH net] i40e: map RDMA vector zero to its head register
Date: Fri, 25 Dec 2026 11:07:19 +0000
Message-Id: <20261225110719.158631-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgA3faRnTi5rjmxYNw--.46192S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF1rKr4UXF4DCFWDGFWrAFb_yoWrGFW7pr
 4Ut345ur4ktr42vrs5JF4q9F1Yk34kt342kanagws5uFZ5t3WkAFyxKFy3Zry3ArWvqry3
 tw1DurZ3u3WUAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piqXdUUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8ggUImsuTmjFJAAA3O
X-Mailman-Approved-At: Fri, 25 Dec 2026 13:45:19 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A VF with RDMA client support can send VIRTCHNL_OP_CONFIG_RDMA_IRQ_MAP
with a valid CEQ and v_idx=0. The vector check accepts zero, but the RDMA
path computes the VPINT_LNKLSTN index with vector_id - 1. For VF 1 with four
MSI-X vectors, unsigned underflow maps vector 0 to register 0x25008, the last
LNKLSTN entry belonging to VF 0. A VF can therefore alter another VF's
queue-list head while configuring or releasing an RDMA interrupt map.

Use VPINT_LNKLST0(vf_id) for vector 0 and retain the existing per-VF
LNKLSTN stride for nonzero vectors. Apply the same mapping during configure
and release. An isolated register model checks the accepted vector and both
addresses; the i40e object builds successfully.

Fixes: e3219ce6a775 ("i40e: Add support for client interface for IWARP driver")

---
Tested: The i40e object builds. A deterministic register-macro model verifies that accepted v_idx=0 selects VF 0 LNKLSTN register 0x25008 for VF 1 before the fix and VF 1 LNKLST0 register 0x2a804 after the fix.
Reproduction material: https://gist.github.com/shaos26/b6e23907b56a82449dca4456d35ccc1a

drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 23 ++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index 74b6c0ed8480..3072d7828036 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -296,6 +296,17 @@ static inline bool i40e_vc_isvalid_vector_id(struct i40e_vf *vf, u32 vector_id)
 	return vector_id < pf->hw.func_caps.num_msix_vectors_vf;
 }
 
+static u32 i40e_vc_vpint_lnklist_reg(struct i40e_vf *vf, u32 vector_id)
+{
+	struct i40e_pf *pf = vf->pf;
+	u32 msix_vf = pf->hw.func_caps.num_msix_vectors_vf;
+
+	if (!vector_id)
+		return I40E_VPINT_LNKLST0(vf->vf_id);
+
+	return I40E_VPINT_LNKLSTN((msix_vf - 1) * vf->vf_id + vector_id - 1);
+}
+
 /***********************vf resource mgmt routines*****************/
 
 /**
@@ -503,13 +514,13 @@ static void i40e_release_rdma_qvlist(struct i40e_vf *vf)
 			next_q_type = FIELD_GET(I40E_VPINT_CEQCTL_NEXTQ_TYPE_MASK,
 						reg);
 
-			reg_idx = ((msix_vf - 1) * vf->vf_id) + (v_idx - 1);
+			reg_idx = i40e_vc_vpint_lnklist_reg(vf, v_idx);
 			reg = (next_q_index &
 			       I40E_VPINT_LNKLSTN_FIRSTQ_INDX_MASK) |
 			       (next_q_type <<
 			       I40E_VPINT_LNKLSTN_FIRSTQ_TYPE_SHIFT);
 
-			wr32(hw, I40E_VPINT_LNKLSTN(reg_idx), reg);
+			wr32(hw, reg_idx, reg);
 		}
 	}
 	kfree(vf->qvlist_info);
@@ -571,12 +582,12 @@ i40e_config_rdma_qvlist(struct i40e_vf *vf,
 
 		vf->qvlist_info->qv_info[i] = *qv_info;
 
-		reg_idx = ((msix_vf - 1) * vf->vf_id) + (v_idx - 1);
+		reg_idx = i40e_vc_vpint_lnklist_reg(vf, v_idx);
 		/* We might be sharing the interrupt, so get the first queue
 		 * index and type, push it down the list by adding the new
 		 * queue on top. Also link it with the new queue in CEQCTL.
 		 */
-		reg = rd32(hw, I40E_VPINT_LNKLSTN(reg_idx));
+		reg = rd32(hw, reg_idx);
 		next_q_idx = FIELD_GET(I40E_VPINT_LNKLSTN_FIRSTQ_INDX_MASK,
 				       reg);
 		next_q_type = FIELD_GET(I40E_VPINT_LNKLSTN_FIRSTQ_TYPE_MASK,
@@ -591,12 +602,12 @@ i40e_config_rdma_qvlist(struct i40e_vf *vf,
 			(next_q_idx << I40E_VPINT_CEQCTL_NEXTQ_INDX_SHIFT));
 			wr32(hw, I40E_VPINT_CEQCTL(reg_idx), reg);
 
-			reg_idx = ((msix_vf - 1) * vf->vf_id) + (v_idx - 1);
+			reg_idx = i40e_vc_vpint_lnklist_reg(vf, v_idx);
 			reg = (qv_info->ceq_idx &
 			       I40E_VPINT_LNKLSTN_FIRSTQ_INDX_MASK) |
 			       (I40E_QUEUE_TYPE_PE_CEQ <<
 			       I40E_VPINT_LNKLSTN_FIRSTQ_TYPE_SHIFT);
-			wr32(hw, I40E_VPINT_LNKLSTN(reg_idx), reg);
+			wr32(hw, reg_idx, reg);
 		}
 
 		if (qv_info->aeq_idx != I40E_QUEUE_INVALID_IDX) {

