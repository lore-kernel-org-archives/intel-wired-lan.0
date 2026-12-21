Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14802606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=fIaRivq6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOJ8xine
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA1F140589;
	Mon, 21 Dec 2026 14:02:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rNmLNMdBkCVG; Mon, 21 Dec 2026 14:02:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1265E4057D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797861777;
	b=dxYIHzL19uQse8nEftcefDjwPehV1b9dcOQv9D70fvuSlnz29SNB8bvq8aJJ7KPyhBOw
	 UtJx41f1gLUu5Ec5Ah00LXGLY/q3ipGZvzaa87z9PxaPaPeAjXpZcBtmfqFDC2TRxydeC
	 qIT+SJ52al08vXT8zpVU+HN+CNrzUpILWuSaR+JB9qmjmcwWS+s9/UDbxYC7aaxhAEPhw
	 g3crou95Rp7wrvYGo772COfaQYr5xi+uP5YuXXV5f6LJQR3EOGrtv0unWXe+GWDTGVrse
	 XoDp1GtyC/wYczpbVBoNg+tVH1y75nPHjRTkPM6A9zXLAHlEUzElhRmzRGhs26RPCVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797861777;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1HyzjCPIRzGYlMeSkDXGwAI4vXcAKfNwZl8F7GtY+eU=;
	b=js5nBILZTDQ4/s+L4gNWnV2qfOvfI6V2u+fDVO+FXQxRlpXjY9enlSG676odBKOdrXMR
	 WtSY4ua1WfOitIQMnqOtXPG1Iz9ChNyTllAVCOlBPHA5M/ei1eetfeBolVd5AA1yjbGLI
	 R/wUTGipcC5k3BUEi3+J3B/MbHQpvspJzZcJYBVXm7s4eORNc10f655kPRf63+SpkqlXy
	 jBAQrpAldqm1aXvejuRQ3MeZCccN1HmGlDsjfGzFilSg2sraPKhdfvBs0Np62Rtpy8bxQ
	 iMCTUT/n8xLHXqdY3rZXkx2LyYqaQAr+0G8geVtH0vQ+MR/LhXLsqw0zV9D6fw4+etA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOJ8xine;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797861777;
	bh=1HyzjCPIRzGYlMeSkDXGwAI4vXcAKfNwZl8F7GtY+eU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fIaRivq6vT08ZoN1R4Xy1eQaUUmuAInrqfyfwmsEk7zl0DGnWs7wWD5PENbXcXxe1
	 O94sTr71B1JMRZ+CqLVo8Gf0/9TYkalBDUm3F4Xfk0NXqcNlLUzbJTQIxsDyDRf85W
	 mmqtu+F5hPxbzSqi8221Uu+/i6DbLKYJE+eyaJxPHm6tYONaM3lF9qQsyVhYIs3fOQ
	 m2UqV9yDDuuOuifOglGefIAg4o5NPVL0luDfOJami1fRnxWC/ZDpnIqda/boB5OgeG
	 GvDu56YHP4BS108mFhTjB0B2uawgk6mWxHj/Y0CtH7ACI/jVCOqhzhJbK/r8LCbg/C
	 SsVRmP+0uaoUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1265E4057D;
	Mon, 21 Dec 2026 14:02:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 58CA3330
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4ACF740556
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8kM0eEL6agpH for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 03:08:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7DDBA40553
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::112e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112e; helo=mail-yw1-x112e.google.com;
 envelope-from=jameswidner2@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=rOJ8xine
Received: from mail-yw1-x112e.google.com (mail-yw1-x112e.google.com
 [IPv6:2607:f8b0:4864:20::112e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7DDBA40553
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:44 +0000 (UTC)
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-8b8fb9dcb2fso5869477b3.3
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 19:08:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797822524; x=1798427324; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1HyzjCPIRzGYlMeSkDXGwAI4vXcAKfNwZl8F7GtY+eU=;
 b=rOJ8xine0mbWOO9WGu3EOAfMm0Vtb1Fui8lFwqxcmsrRKI+Cl4z2tEDDzjMl7HDdhY
 3vE3bDNbTEhvcXifvi/IvO9KUCgEtbpeWgAEo0TIBIlmd1Oi10+aDoHgKkcdaTtlW2F4
 7bfONK4+SGDrcjkdj2ApT68n00Kkti/wD9EgRoaUM2G5q1/KlPBt0C/vbzyuohW0dYTT
 0w/2QgfsLsvqVEPq7pytIyukDoU/ysJvnf3dNsV6w5JKLH2XfTmaKMIU+P7YVAG+AxKn
 smY86skwylWGCQipMVZwrXM2vq5/Knf3ByX38TJAPIIJnZmLZMNTBiVkTBvyZOpFoeAt
 p/Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797822524; x=1798427324;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1HyzjCPIRzGYlMeSkDXGwAI4vXcAKfNwZl8F7GtY+eU=;
 b=sUIpRdnIwxqe/P5UMw8wrvysN1EsYF/Goigjki8uRRC8QkUy6i8JgsuLobR7aIsOb6
 STuFR1rMtDeqc/7SRMoryAOaXaNSjOIEEYGaSz3FOyqsVvJEskq1Qj+pmZGF/+ILNhpA
 aujG54fWIx0bv7JILWmNaxtI1sp+Do528VvlHlneT4gW1KACl7pqetmNQM+mmCsURXZT
 DuR5FnZ7f+IRh5spNT+vay3/47DyxQvQ7Gerbi2sMH7RzYwqAYkFWcTsk3wyqwbprb8L
 639iDQSKFYO47Ks4hTkdv5HS3FRY3wjSA9QRGxv1WAFd+r12b41Oz+cDq2tvqWXoZvuh
 qIVg==
X-Forwarded-Encrypted: i=1;
 AL+hErEYbgP6y6QFZ+FlbxhX/RcsvuOSwkx/hEhOqLCTzRPwD+rE/HMeqGJk4Dw1qo/c+RI6nHY8d91/R4qvm/Faygg=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHk0U4nexRz5qRVqV3374hYxEFygPidwALmynWXXhCNAdvgF5nz
 YGor2IY82rVJ9XbSbStoLvvgPVPGiWByuXzSf58869ztK2ybkzQldlJp
X-Gm-Gg: AZFdTZdeDkg7gJu+XvIsPHJZA33F2IHczbm4S79mDJ9ubfJCYoTDUfqMY0OvT/11f1b
 0Q00D7G9rkncdZxDQp85GysUSihfAxZIB4g++uQxLOb5zb5/+BWL0XR9jf36dY59i4DMdjb3xdQ
 jRHnlMPCinOyFv9IXmGEmb5VYefeljutIo4VH7+iCO2M/Jeievuy1iN9Vg5zxPEui0MeqnmxK+W
 +3bUmlcPXBglN4c+1fKma4jBX+L94gCcQtocMtnbLUQIRyhNNlCWwImnDspvT7YAlFe/k+PURnS
 iVb+bcyvqshlDkalp05qd91sahxsRzbIjOT9p2fxAQTDEsrXaiLx8NzQIa4m3QGU4oqPYVDazlB
 6tchm/gD/g3xfh4UYrwj6dEgduAQAvKCP1uuXrYi5WdTB6FZBmsCV5SWx6Dda9dC9rJWVA0AaGT
 zcz7zu9sQDlljSwfs5wiIak4jtX/IYNatfqgpr9ZQGxn5egGTsjpQcBdERXcJqbFc/X37B8AtFO
 bxtpgTobSQBVVdoLA9j4VXspgjltAMHdtPo/DjK3Rvpvp9J9jav+GeMlQLKGpVthDtITHz+VJYd
 4bxPw63uPjhfva3Wm0ob0EcsaJdXDsLoXEKSx4wkBgO/L4gW+2fakXbVz9+g0Fwsx6cVsxz+kiy
 +essT/K1cL7qCWMv3D+FWMGjUXpE=
X-Received: by 2002:a05:690c:113:b0:8b0:c71d:2b2b with SMTP id
 00721157ae682-8b8e33ed297mr25982237b3.45.1797822523930; 
 Sun, 20 Dec 2026 19:08:43 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f6cbab58sm15724897b3.8.2026.12.20.19.08.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 19:08:42 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
 Przemyslaw Patynowski <przemyslawx.patynowski@intel.com>,
 Avinash Dayanand <avinash.dayanand@intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Mitch Williams <mitch.a.williams@intel.com>
Subject: [PATCH iwl-net 4/5] i40e: report VF cloud filter delete failure to
 the VF
Date: Mon, 21 Dec 2026 03:08:34 +0000
Message-ID: <20261221030835.2626358-5-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221030835.2626358-1-jameswidner2@gmail.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 14:02:50 +0000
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i40e_vc_del_cloud_filter() stores the result of the delete in 'ret' but
answers the VF with 'aq_ret', which is still zero. If either delete
helper fails, the PF logs the error and keeps the filter in
vf->cloud_filter_list, yet tells the VF that
VIRTCHNL_OP_DEL_CLOUD_FILTER succeeded. With one delete pending, iavf
then frees its copy of the filter, so the PF still has the filter while
the VF has dropped it, and the VF logs nothing.

The handler does not look the filter up before sending the delete, so a
VF can also ask to delete a filter that the PF does not have. Whether
the firmware fails such a delete was not checked; if it does, the VF now
gets an error where it got success before.

Use aq_ret for the result of the delete, as i40e_vc_add_cloud_filter()
already does for the add.

Tested on net with a KUnit run of i40e_vc_del_cloud_filter() in a QEMU
guest, the firmware replaced by a stub that fails the delete: the VF is
sent 0 without this patch and -EIO with it. Not tested on hardware or
with a VF.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: e284fc280473 ("i40e: Add and delete cloud filter")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
How iavf handles the reply was read, not run. The reply carries the
helper's return value, as the add path and the other handlers in this
file do; the add path got the same change in commit 4e20655e503e ("i40e:
Fix adding unsupported cloud filters").

The test code and the logs are available on request.

 drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index 74b6c0ed8..a5b8cb9b4 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -3789,7 +3789,7 @@ static int i40e_vc_del_cloud_filter(struct i40e_vf *vf, u8 *msg)
 	struct i40e_vsi *vsi = NULL;
 	struct hlist_node *node;
 	int aq_ret = 0;
-	int i, ret;
+	int i;
 
 	if (!i40e_sync_vf_state(vf, I40E_VF_STATE_ACTIVE)) {
 		aq_ret = -EINVAL;
@@ -3859,13 +3859,13 @@ static int i40e_vc_del_cloud_filter(struct i40e_vf *vf, u8 *msg)
 
 	/* Deleting TC filter */
 	if (tcf.dst_port)
-		ret = i40e_add_del_cloud_filter_big_buf(vsi, &cfilter, false);
+		aq_ret = i40e_add_del_cloud_filter_big_buf(vsi, &cfilter, false);
 	else
-		ret = i40e_add_del_cloud_filter(vsi, &cfilter, false);
-	if (ret) {
+		aq_ret = i40e_add_del_cloud_filter(vsi, &cfilter, false);
+	if (aq_ret) {
 		dev_err(&pf->pdev->dev,
 			"VF %d: Failed to delete cloud filter, err %pe aq_err %s\n",
-			vf->vf_id, ERR_PTR(ret),
+			vf->vf_id, ERR_PTR(aq_ret),
 			libie_aq_str(pf->hw.aq.asq_last_status));
 		goto err;
 	}
-- 
2.43.0

