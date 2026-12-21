Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D1F606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CU2/p5Un;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nazal8Uz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B92954055F;
	Mon, 21 Dec 2026 14:02:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RBD_o5EliiKP; Mon, 21 Dec 2026 14:02:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9F15D40574
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797861774;
	b=Th19xqO0R/F8hahyQY+uC73fSHpvbmETL++5pG1nFocBuBTGFh8b0PoWBOJrXE1QpimQ
	 +H1HpSosez1O3jUIN0TNoqWfWxQJrRVlSTCB7kdZMNArghn+DT4uavMxZTWtuorzXbOjM
	 nUGUdEdIp73rgkEIPkpajSS77Miwz4bWdF6cjTEUOMCTT8ovuhl23H09rURyrvRStUne3
	 BbIYEOcM+I526HkPQNfL3iH9whDLjiE0ytMIucROQwTFZVFwFwI/G9XG1cXw31Xv/tVmM
	 oB7jAAWBN/hxPeXyGSV4V1KMeeE/lb6g/lL1K/HCIpopr/xVgr4IJiB/+rXh2W3GJXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797861774;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CtcBiLRO9+wGrQnNJHnO6bSph+rbQxwcykHlus5hImM=;
	b=JoITJiXYdwank+/Ll1vLq6bLsWsTkzj7zqiwsR331u7jWO548tNYmFJX4b3cxFGUuKY9
	 dQWPYeLktoVTrwMUyuv2D33eiua0ySE5/lxuuBJAzqOGaKOVqJ+OhNIXzvw34ghJDVJcE
	 Sme8MhYx6Q41awZbvQG8hfPNjn16CmzGj0ETpLxK+JdW7LlBBKFHF4dEnEYnS6VNMtyJ/
	 T1MAULiK62vm0aEisAtsKrb9goo0V21idIE4tgquN2Laky209VrToVyHRfn2ZfzfGk1OK
	 ilMqEp2Q9mammCF7OHLdKBhKxPy4RyWnSYAUeXb5tPIGA9IJ18XrVkidMBsT9ZoGUuA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797861774;
	bh=CtcBiLRO9+wGrQnNJHnO6bSph+rbQxwcykHlus5hImM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CU2/p5UnJVYVX8fxY4FQ7kbptjdWrmaGs+Da7NdnUcJiKJIi59lpKlCRhiCA8ZbDh
	 N+wBQLm+Ii5uN7bmsojoPp2gDCQw/XWyoh/oxEgzkZ4zhY3wWGYWYXRpMSSuhw0on2
	 xfAyaMW/MluKxnq4UNZyBaQrVz72KUjKtyyB2Xsp3/LNwem59v0aFFQCINKRfsig9n
	 sjAZSev3fFouF5tsC+gH++RhMtcykvQQUbQJVYX7TSpBhFX+r2/utQXFdm+C/qYrnr
	 4v8/ABmHSIpAHPs8Pk2nb4LWlxBqlATsShQSwuRgUHePs9lA0hY6RUAq3gRqesUqsV
	 UwjFzwMPJ4wkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F15D40574;
	Mon, 21 Dec 2026 14:02:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F218330
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9147780D3F
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1XdkAgDm8XYj for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 03:08:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C224780C84
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1131"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1131; helo=mail-yw1-x1131.google.com;
 envelope-from=jameswidner2@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Nazal8Uz
Received: from mail-yw1-x1131.google.com (mail-yw1-x1131.google.com
 [IPv6:2607:f8b0:4864:20::1131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C224780C84
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:40 +0000 (UTC)
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b4e04eda5aso27022057b3.1
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 19:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797822519; x=1798427319; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CtcBiLRO9+wGrQnNJHnO6bSph+rbQxwcykHlus5hImM=;
 b=Nazal8Uz0ctdaCq0R9ZYENu7ex1OysvkyHS3DlXgV9yhztxOxISmCZaOBAyYOPwKSj
 FMnQjit0iuFDXI0SEuw3bv5JdRcjgD317kdX33Mza3qLTyG/fDcyUHPS9WEibrootqNW
 sVneTOep4gIRBAPky8icoxVi/m1Fyki/DUsLa7yrRnWQ713SOEiBgWwY65H85gjPVEHW
 gK4RDyK7XBk+FTyygaZpO+2UUWo0eu7dyg/M18NPBRCKdqvaCr4yMNR24ECP7m3mcfsG
 BeWQ0NUtxZ0d5RGzqoWpXczoEwvplFIYpaBp+qiDlJve98Wbm0Y8ELevF8yaKqRlyC5D
 Xxvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797822519; x=1798427319;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CtcBiLRO9+wGrQnNJHnO6bSph+rbQxwcykHlus5hImM=;
 b=mFKZfTLA10jM3GuhTm/x9v+MII45LJdyX+OLvvwYcyRaHM74xwxGrBvC3oUZSk8bvk
 B+IGS37oBUUmWtUU/9EAQ3+kzjraDPOakYTNnlJk0hP4s0e9KSwscF6fdagixRxK2HI5
 IpdwQEPO/AdHi5puipn3eB7rTB/SItNi5ORCQgMU2gDY0BzO6ZWCit4xTqWnENSku0LH
 8SVdofvepq4FshKaOM7LwBfyVpdxRuke+vYC4OGwEMMAFT2IwGhivjfNBTbgRJ4gcAyh
 oKVlCzKhqEmL28DURwTp/BptiFQSnXUU+LRPACfdVzt1GvexDGEG117Bvfr0xZ4j4MmB
 5upQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFruudOuySltM4/MDzC2CBW3CeEFKpAXtkdjTW0/TkeVzjpBYacp5aOzWIyNQ2cRVguAiJXvePc4Qdql2OiEsg=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEGD4vCUVzF/Y/Wjux8tsJUJ822xAiVUSRZePadZwYV/Ps3qvVf
 rzGn0V/ebTfJMCLwhXAxBARFwQ8I0L0d9DkulJlr/UKtA9pBmIDWKWqi
X-Gm-Gg: AZFdTZc7jjUzQNEstzEpXivJ69C+0DtIw61ktf9Efx2jz1/RtQXlAiN5u3+WoJNzszn
 M6yuUWz3tnZOXH0a81oPJV/ObV499dz2kmplJA4ucK+Y+SrXIEf+O0TvkNGIl9y3nZHrsP/Ln6m
 HxdJExzuztBSaYdslY2n9GjNFahwNNaYMBMk7PQIAC1PZ9yIu1BNkPL2hQ90WNJSvl3Nbt6UiOn
 wlIzEhoUEj11z/dCBSkFG2743kfc/fhkmjD91hTDRCwRx4TCsoFzS6ghSaD/4xc/hmEZqoapYzG
 crjPs/w4TB4WEHkHgLOeW4Fq01nzI6UhTnUH0ZLMFU/Ly+oSs++ryKqQXa7o9ldHgRNDrOzGZQv
 +OGStCVb85MGCB/AV2tZgHihSrf8uceezMFVKOv72edGrsmzzBvfIPDGTXg5hBsnDNlpgOSAUJE
 LRifyp8vcvbMc+Z6+unhMjKz8C04AvHhoUIhzjJPNOmgi7xfid2TsHexAUG82yBVGMcWgIkPWzh
 Uv1U1EblyPiZPCD4MgeavXJHQss8UVscJKnr9vv5g+pHhERA4TKVAVm92ERLrmBqu5pofpqvBL7
 sUeTMeNopqanDt3OxcYObyxMS3LdljN3sBo72jp2XPJr5cCj5rdhhkmdwB0JrwwpJ3Cmah3s5wI
 5T+7qOg==
X-Received: by 2002:a05:690c:6893:b0:8b8:fd41:7420 with SMTP id
 00721157ae682-8b8fd418793mr7081187b3.22.1797822519201; 
 Sun, 20 Dec 2026 19:08:39 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f6cbab58sm15724897b3.8.2026.12.20.19.08.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 19:08:37 -0800 (PST)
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
Subject: [PATCH iwl-net 1/5] i40e: restore DCB state when port Tx suspend fails
Date: Mon, 21 Dec 2026 03:08:31 +0000
Message-ID: <20261221030835.2626358-2-jameswidner2@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i40e_hw_dcb_config() sets or clears I40E_FLAG_DCB_ENA for the new
configuration and sets __I40E_PORT_SUSPENDED before it asks the firmware
to suspend port Tx. If Suspend Port Tx fails, a PF reset is requested
and the error is returned, but both changes are left in place.

This path is reached by a dcbnl request with the firmware LLDP agent
disabled. A PF reset does not clear __I40E_PORT_SUSPENDED; until a later
DCB reconfiguration does, i40e_vsi_stop_rings() does not wait for the
queues to be disabled. I40E_FLAG_DCB_ENA keeps the rejected value until
the requested reset has run; the rebuild normally calls
i40e_init_pf_dcb(), which clears it.

Save the previous flag value and, on failure, restore it and clear the
suspended bit before requesting the reset. To do that, move the reset
request from i40e_suspend_port_tx() into its only caller. The VSIs stay
quiesced for the reset, as before.

Tested on net with a KUnit run of i40e_hw_dcb_config() in a QEMU guest,
the firmware replaced by a stub that fails the suspend: the bit and the
flag stay changed without this patch and are restored with it. Not
tested on hardware.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: 4b208eaa8078 ("i40e: Add init and default config of software based DCB")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
The requested PF reset did not run in the test (the service task was a
stub); that it clears the flag but not the bit was read in the code, as
was what skipping the queue-disable wait does on a running port.

The test code and the logs are available on request.

 drivers/net/ethernet/intel/i40e/i40e_main.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index abbc71e81..4c092c6f4 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -6870,7 +6870,7 @@ static int i40e_resume_port_tx(struct i40e_pf *pf)
  * i40e_suspend_port_tx - Suspend port Tx
  * @pf: PF struct
  *
- * Suspend a port's Tx and issue a PF reset in case of failure.
+ * Suspend a port's Tx.
  **/
 static int i40e_suspend_port_tx(struct i40e_pf *pf)
 {
@@ -6882,9 +6882,6 @@ static int i40e_suspend_port_tx(struct i40e_pf *pf)
 		dev_info(&pf->pdev->dev,
 			 "Suspend Port Tx failed, err %pe aq_err %s\n",
 			 ERR_PTR(ret), libie_aq_str(pf->hw.aq.asq_last_status));
-		/* Schedule PF reset to recover */
-		set_bit(__I40E_PF_RESET_REQUESTED, pf->state);
-		i40e_service_event_schedule(pf);
 	}
 
 	return ret;
@@ -7013,6 +7010,8 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 	 * and suspend port tx
 	 */
 	if (need_reconfig) {
+		bool dcb_ena = test_bit(I40E_FLAG_DCB_ENA, pf->flags);
+
 		/* Enable DCB tagging only when more than one TC */
 		if (new_numtc > 1)
 			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
@@ -7023,8 +7022,14 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 		/* Reconfiguration needed quiesce all VSIs */
 		i40e_pf_quiesce_all_vsi(pf);
 		ret = i40e_suspend_port_tx(pf);
-		if (ret)
+		if (ret) {
+			clear_bit(__I40E_PORT_SUSPENDED, pf->state);
+			assign_bit(I40E_FLAG_DCB_ENA, pf->flags, dcb_ena);
+			/* Schedule PF reset to recover */
+			set_bit(__I40E_PF_RESET_REQUESTED, pf->state);
+			i40e_service_event_schedule(pf);
 			goto err;
+		}
 	}
 
 	/* Configure Port ETS Tx Scheduler */
-- 
2.43.0

