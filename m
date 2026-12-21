Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203E0606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 16:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=V4zsxrx/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tihd8i1R
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EC8E440572;
	Mon, 21 Dec 2026 16:36:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dV36oCHg6Mpx; Mon, 21 Dec 2026 16:35:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D2D5140569
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797870958;
	b=gHJVtRokeWUm0rCL17xjkX9VzcAqEhj0R9MXZ5KFD/Jd48MgkJzWniGKowtN21JN0tLV
	 QcWueSyiF1e0+C9IerB3qZKQk9zVF+gVZ5wZCANjkGbrMSNoGvAIi9HtZyW4vYbt3BUDi
	 7t5ffcgzG8WWnoLf7F+3WlVqj1+dC0CJUXhHhplSldJ8HOfLIsiuxIVjpbI5OyMboQvTU
	 x3XnHwpSL/gki5S03gLb2gAYjawmSu78gZy4cnzchBTUDuefCB+lqjGlg/+W9QlF0nQTj
	 zVy0WFLGT6PEGq1pq70VyU4JwnO2dsjHgOOqyNlzrJDuh77aYDcdesR8w3cWxAtu1WA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797870958;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6/uh80oKSmcebACtCTi4cc5DVujJguB0chlAVyAslIc=;
	b=lzdYEPDp3a1Br4enFl3aDQEizcQbBm9GcviIoBhyMML+zgZ/81bnV6yVv+/KJN+dJyEF
	 6c36Z6Tw28Vn5IrbzAb9C1TwiW6YbJp0R6H4fY6cbzdof/qsvMaOVc+rN5OF8jZrA9473
	 jQF1jxrPMruYWLN9xLybN4OAioYzM8zokYLD5jtvG4Yt9l8wbS5gmpVtLZGwD0VPsb9qN
	 a+h1BBbv3bMqgtxYWjTsO7EAHIGxpBG1ZTyaveAqMl+4KI7AIofZHhafUfYGZHcmE2bHT
	 kFiPzFQiKGU07CgNMLbLpsauw/mqXJ6L5HeISOexUdmaCaahjJTm3KSPVnid/SuBBCg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tihd8i1R;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797870958;
	bh=6/uh80oKSmcebACtCTi4cc5DVujJguB0chlAVyAslIc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=V4zsxrx/QSiCzRvFnhUNc5QhURtwR1f7Q5dopildyyP3bQzfbd78NXkMBF87NAD0W
	 AHm7EgrxyNzPAViIYJ9615/DyBfjWYo/w8miKaQ6Ha9a+M+Z3cbOhvPMmRAJy7V0Fl
	 2yy1U85GtJCRenmv/zk/6JLaluZLYvsSl2LKXNLgJkZuiH6v+cFQo3XqhnumEYrh7W
	 CJnXK7xOssYXxVXVoJ4VO2R5tVHX3K5+7PHH+g37hBTFVuZCZk0NAgRBzVW+zfJW40
	 KQfxKw+g528OQHOkUHQVItweGpOtPTOrzL+1U9qtU387ZmuXgXha2TR7BXUBhtnf0J
	 AfRnCrh/EQ3Yg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D2D5140569;
	Mon, 21 Dec 2026 16:35:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1524C105
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 15:52:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 06DEA4055C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 15:52:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XGb0-iiD0jZy for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 15:52:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E0FD140553
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::12e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12e; helo=mail-lf1-x12e.google.com;
 envelope-from=jameswidner2@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tihd8i1R
Received: from mail-lf1-x12e.google.com (mail-lf1-x12e.google.com
 [IPv6:2a00:1450:4864:20::12e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E0FD140553
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 15:52:31 +0000 (UTC)
Received: by mail-lf1-x12e.google.com with SMTP id
 2adb3069b0e04-5c56e8381bbso262504e87.1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 07:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797868349; x=1798473149; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6/uh80oKSmcebACtCTi4cc5DVujJguB0chlAVyAslIc=;
 b=tihd8i1RThznVhB90nTJlef3whaFAaJHO1Xcps780IMJFUBAxhTamqD8et1NFSF7iB
 VC2tnyo5uEC6KNW0P51mffBYNQs42YJs0jvPEw8qbuYN1O+xQ05Y+rS7+1K31ivI1MV/
 7tqpxnGb32g/CuuVelWtDuJM2ksz1IM3jMRfEM8q0yftqhCGCDOsRkhGtq6Gln8rrYbA
 zqQI0o3lV1p3hxTz3IG99TfBRUsw3E/S18dJg5SzTHSWrY8vltftZpKaKNLZl6CdihWs
 Rj8WPlA87mhf6eYgU6XibJRToQV7+1xfp2kImfCS+PZa8b+HtnajiCoW4XuJGblCLCjF
 JPiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797868349; x=1798473149;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6/uh80oKSmcebACtCTi4cc5DVujJguB0chlAVyAslIc=;
 b=tKtIvYLIg/FRlZMxI6W1s3qzq6pVdMgtDSn87TBoK6OAixB83vGce8g/xQhtz6+x9j
 ghxxmnwm2Rm415jdvDvQ4odRqvXYxLxfTsYqqFIpAIdKNKgrJNa91k9Lp+8ggEPg00QA
 5sypPyPDzScV5FFhtgziQKbRdVTMHqhoBHL+I9CsfgMHJGacGKf747wen4CfGRVQmWXb
 Iwabq/E8NPepslEIyVquJBJhoxExkysqMocKOb00Q9oDru0OYjoFV4fsdmExI/sdPeLk
 nk6j7jRi4+09hEsKdrgsDyzSsYKf56qqPtclC5gOGmkh1oLIm2TZisKPhwIikOI6fOQQ
 hWeA==
X-Forwarded-Encrypted: i=1;
 AL+hErGhrwZ9tnTSYrmWF/0YEkmBK/C6BhYl4a7XndnvvpMEvDQUnAJvFNBh4FRRgVyUeOxNdBS5MNd9h9I+rUriBP4=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGBvCVPzSLTDZdFwxJB818t3NPLYgxxZb76snvwGI/lXSVEOAjx
 TOu0O0uKCy2kjd+12pLja3kXDesH5fgrTz2l+oQSavCHIZeEtwl98q4Xc+aSZdB47DTkmfBiSST
 UYJce21QTnNiHE+l601bqCSCosA+rp1w=
X-Gm-Gg: AZFdTZc+JWFrSISfruJQ3Gfky1nWVqzk8+r6AVw9+Wd0rCzQjbBQAKWfy0ilLmLkBtu
 xa3O0qZ73tWLC+4UK/zZCpcclyIuEYzVz6omuz459W9pUXddFgzS3jWfwSvsU0BpAQpWNyaWcGp
 bjeh4fs4MQP9JBLuK7NxQx3JK14YsIp1uTS4ogsyLDnI9mgoD2w4A9w/ayck9y11g1SzyrO0l0W
 J/ngBnNMoxbNR4mSFsnRRdnhpFwszvtKDaNe7l5cE91XRMaIX3RBifpLhW96S6WUryZzfeTBAwW
 EmWsqmIvPb6YCf5QJNxaLyui1QgQDpU9fXv9hj8c4eSvzu7L/yeaAO7BE8iqx0sP+Ks69r3jG0b
 4X2VNLPpHqRkVUTkPi1SHwzqphgrdY/tJOpf/l5+3OdKEkQrzupGcnsBtp5T9x16FHiRZMHk27W
 sTcikpISh9NPsbLQ==
X-Received: by 2002:a05:6512:b96:b0:5c3:9f38:369b with SMTP id
 2adb3069b0e04-5c59eb604e0mr77745e87.1.1797868349102; Mon, 21 Dec 2026
 07:52:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
 <20261221030835.2626358-2-jameswidner2@gmail.com>
 <PH0PR11MB5902FF582523042D9569E343F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
In-Reply-To: <PH0PR11MB5902FF582523042D9569E343F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
From: James Widner <jameswidner2@gmail.com>
Date: Mon, 21 Dec 2026 10:52:17 -0500
X-Gm-Features: Aa3M54qzY_0zBygfCSaA_tSMkUEYs2PR27Nmai264X3zZgsU81i2_YV7-mc0yb8
Message-ID: <CANY+HFeOn9f3ihaC2PZJX8ycvBWOSU17ENH77=fM2DqNvp+0pA@mail.gmail.com>
Subject: [PATCH iwl-net v2] i40e: restore DCB state when port Tx suspend fails
To: jedrzej.jagielski@intel.com, anthony.l.nguyen@intel.com, 
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Cc: aleksander.lobakin@intel.com, maciej.fijalkowski@intel.com, 
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org, 
 netdev@vger.kernel.org, aleksandr.loktionov@intel.com, 
 arkadiusz.kubalewski@intel.com, harshitha.ramamurthy@intel.com, 
 przemyslawx.patynowski@intel.com, avinash.dayanand@intel.com, 
 jbrandeb@kernel.org, mitch.a.williams@intel.com
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Mon, 21 Dec 2026 16:35:56 +0000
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During a DCB change, the firmware can reject the Suspend Port Tx
command. Before this command, the driver changes I40E_FLAG_DCB_ENA and
sets __I40E_PORT_SUSPENDED. If the command fails, the driver requests
a PF reset but leaves both changes in place.

A dcbnl request can reach this path when firmware LLDP is disabled.
The PF reset does not clear __I40E_PORT_SUSPENDED. As a result,
i40e_vsi_stop_rings() can skip the wait for disabled queues. The
rebuild normally clears I40E_FLAG_DCB_ENA.

Save the old flag value. If the command fails, clear the suspended bit
and restore the flag. Then request the PF reset. The reset service can
start at once. Restoring the flag after that request could overwrite
the value set during the rebuild.

Put this failure handling in i40e_suspend_port_tx(), as requested in
the review. Its only caller, i40e_hw_dcb_config(), saves the old flag
value and passes it to the helper. The VSIs stay stopped for the reset.

I tested the path with KUnit in a QEMU guest. A stub made the firmware
reject the suspend command. Without this patch, the bit and flag kept
the new values. With this patch, the driver restored both values. I
did not test this path on hardware.

Codex Daybreak, DeepSeek 4.1 Heretic, Claude Mythos 5.2, and Claude
Opus 5.5 helped with research and tests. I reviewed this patch and
take responsibility for it.

Suggested-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Fixes: 4b208eaa8078 ("i40e: Add init and default config of software based DCB")
Signed-off-by: James Widner <jameswidner2@gmail.com>

---
Changes in v2:
- Move the failure handling into i40e_suspend_port_tx(), as Jedrzej
  Jagielski suggested. The caller only saves and passes the old flag.
- Restore the state before the reset request to avoid a rebuild race.
---
 drivers/net/ethernet/intel/i40e/i40e_main.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c
b/drivers/net/ethernet/intel/i40e/i40e_main.c
index abbc71e81..687d2d6d0 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -6869,10 +6869,12 @@ static int i40e_resume_port_tx(struct i40e_pf *pf)
 /**
  * i40e_suspend_port_tx - Suspend port Tx
  * @pf: PF struct
+ * @dcb_ena: I40E_FLAG_DCB_ENA before this reconfiguration
  *
- * Suspend a port's Tx and issue a PF reset in case of failure.
+ * Suspend a port's Tx. If that fails, restore the DCB state saved in
+ * @dcb_ena and schedule a PF reset to recover.
  **/
-static int i40e_suspend_port_tx(struct i40e_pf *pf)
+static int i40e_suspend_port_tx(struct i40e_pf *pf, bool dcb_ena)
 {
        struct i40e_hw *hw = &pf->hw;
        int ret;
@@ -6882,6 +6884,8 @@ static int i40e_suspend_port_tx(struct i40e_pf *pf)
                dev_info(&pf->pdev->dev,
                         "Suspend Port Tx failed, err %pe aq_err %s\n",
                         ERR_PTR(ret), libie_aq_str(pf->hw.aq.asq_last_status));
+               clear_bit(__I40E_PORT_SUSPENDED, pf->state);
+               assign_bit(I40E_FLAG_DCB_ENA, pf->flags, dcb_ena);
                /* Schedule PF reset to recover */
                set_bit(__I40E_PF_RESET_REQUESTED, pf->state);
                i40e_service_event_schedule(pf);
@@ -7013,6 +7017,8 @@ int i40e_hw_dcb_config(struct i40e_pf *pf,
struct i40e_dcbx_config *new_cfg)
         * and suspend port tx
         */
        if (need_reconfig) {
+               bool dcb_ena = test_bit(I40E_FLAG_DCB_ENA, pf->flags);
+
                /* Enable DCB tagging only when more than one TC */
                if (new_numtc > 1)
                        set_bit(I40E_FLAG_DCB_ENA, pf->flags);
@@ -7022,7 +7028,7 @@ int i40e_hw_dcb_config(struct i40e_pf *pf,
struct i40e_dcbx_config *new_cfg)
                set_bit(__I40E_PORT_SUSPENDED, pf->state);
                /* Reconfiguration needed quiesce all VSIs */
                i40e_pf_quiesce_all_vsi(pf);
-               ret = i40e_suspend_port_tx(pf);
+               ret = i40e_suspend_port_tx(pf, dcb_ena);
                if (ret)
                        goto err;
        }

--
2.43.0
