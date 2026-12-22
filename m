Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4AC606A336
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 22:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=70H35Vms;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XXGUejRD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E829260A8A;
	Tue, 22 Dec 2026 22:08:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aJ6r_nHmuSuX; Tue, 22 Dec 2026 22:08:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EFBA260A3F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797977306;
	b=nJbevZdSIYmHQL+pwnMaz98jWrF8fdlMHaEyq/wB2reEpQuwAiidJQ1Idq8ZOrXBLQEX
	 lsxu9VSKfO+/2C+ZpXou/fTqwiSv+bNjrOOFVIfWM4qTvf2ok6lD5hdXLh4oenZiRsdfY
	 PlQSW+ilHF+vaMsy6weLKtLJQTa9OI0bhAgcVpWZPDPg5zGpznIFVs53oie+U9Kg3k2MW
	 0a3UBoAee63N3gO8Qj84XnF8J8zwWbnuB0L+XjYjFJFlKT2V2yyOvpDlll1UUpmRHr0tL
	 yUlXpb03XGLa8ZCcVmNrW0ZwUOsJ2hv2jWNxB7vf6tswfbCYabx7U73rWn4uF12Lb0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797977306;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3fm1QABmFHEvJ5eKq6AeqqnQWGqIp/A2+L52a2xkkcI=;
	b=mQVppzfDBcotnAgcpKsKMd7e5xE+zNaFDHrxx7C0O1s5TOV1WVPN/tG6WxVjZo0tdfH5
	 5rnk8lxeEZ+8gM0sqWHSrnTa7WUl6tCnLqZGvBptmuYhKnWrxqrx5Iswx6tJnEU2aV30e
	 rdK3hZfzUB+Tvv28cRV1QYCrojdi7YcXxYknAiXGkU+aoy4eHr6vrPsPbCraCLcyagPwF
	 l8xc6t2pQlVJlx6qdNEEGDV8ejSge0tSWWxrL2jfhfq9aJ0B26KlJhTMegf5opa952MFK
	 GmG9y2QZPOpG2JfAwOR2KLien71tAQPGeLm9rTcCbaHHJYjtgzHpK/DbKs7AIZctBiQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797977306;
	bh=3fm1QABmFHEvJ5eKq6AeqqnQWGqIp/A2+L52a2xkkcI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=70H35VmsmwKev3EPOuUO5ZsWw9VbVLAXF/qbm+I/p4nS6Wo9UrpM0939bLrZoP/k3
	 H8T+HPqX4Yk/t+ALTlYCHc96uRv9I2hPz6hgNfOMDZkyC4gHnJ9x4d3wAsgVMFSKXQ
	 6Xr9Yw0ILfg9MyC/BbV6RbmWiLtL2VujWb49XKvA9RzrLULZ1dfWEMOWZchBmSdhTv
	 BM4NXpHtJ4xLmtBUpCkI35FGl++UdKCs5ZzbUx/NLoULyykYteWz8k3gyMtS8WHDtI
	 dSnjEnSMg2oEqkFRFmaJlseoaHBk7DMZayUB5W5VNw2nRQODg4Wq7Ockv3i8hKSLqd
	 sMLWq34Yhittg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EFBA260A3F;
	Tue, 22 Dec 2026 22:08:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2065A105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:08:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 05F94404C8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:08:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2IvBZRrTDbsS for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 22:08:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D967140430
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1136; helo=mail-yw1-x1136.google.com;
 envelope-from=jameswidner2@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=XXGUejRD
Received: from mail-yw1-x1136.google.com (mail-yw1-x1136.google.com
 [IPv6:2607:f8b0:4864:20::1136])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D967140430
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:08:23 +0000 (UTC)
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b9217a01f6so7164797b3.0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 14:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797977302; x=1798582102; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3fm1QABmFHEvJ5eKq6AeqqnQWGqIp/A2+L52a2xkkcI=;
 b=XXGUejRD34A6nUDVuieE3XvQkN0Ssekgn9CkIi1IO2C3PdN/N2jx5lescI//tb4yJt
 XVcKWjUaFe3NRUXHxgufC1tAzB0da293mUx3Na8fGa/KyOwAwyiOOwhKwEaiD94DQOuj
 /uVOrsbMNQMAPdfKlA5JMLDbrzR4lLnkVyGBAV1lpcMN38S0oWrEv2IXNDY9ejMiwBHE
 fgqSzduwU1BNA/zdVsbS7RqBx5IaD8QofGgmm339zt8Kzi4klut6oczLaEOvj4oOcKuY
 2ECwRKLKJUcnRpQFLNolD3VgAuGnEzEWzkPKBT7xN+O5txoNkjhJTg6+xP85moEUfANV
 pAbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797977302; x=1798582102;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3fm1QABmFHEvJ5eKq6AeqqnQWGqIp/A2+L52a2xkkcI=;
 b=Zl1s/fyPJV0YguUU3ysjmS7MspDf8UrHNu7l0Xepcbjxi09UyI5RO/7EnaYQo7/Nyl
 lAtQghOS76FBKFj/5YOt6SLoL8bDC9Croe/oZcyI3rwsGzo5OXSpoc9wJc+w5yFYx0ZB
 86puQ5CLbRqARzpQOA7BNjeBXe0Vu4L8XCtDxFkAbp1VjCyqFcengkGvbI1Eokn/q9AT
 KboYoJUJsv7cccR9IVDhepz9hol+u+Wri2AW6w0rbJ8VpOjZvXZcBS8mvswh3S/u2gEB
 QLhPt5qLnVxhZcVdoKoi7lPIg/hrV52rMNoAc3XHVb4zY/fh0RhL24xAZp2dDWrV/tlm
 Ec4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGUuukmGO2KdoAPSTOTN18HiA2ASQ5NdCbqgx7qdQhvwtUhbBB1SMSGw/t1XurxpT5y03Z+fn4mAF/sAC0HhlU=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEKvZ/4TBZNaV1IGO8GDZReJ5/fwLzYyYSTFXfefowEE3CHetNS
 fAmogiBLAL3Gcco8vWogfyapR2OXYtyh6nYWJ88VFiVFz7DIhXWYAp42
X-Gm-Gg: AZFdTZcBj5ZOf4vsdap6uANstEJfdtV3eVKXvDy256pqtuNMEakDp/8J0U2EiMIXudH
 DaxJ9ThYbzvxJkkGyIjRC9tXOoTLTK2rYe3pmRhXYdxuJt+e2xGX4RjLlvORnh+XBBB/2bTHb5E
 +Td9u+HTRsFIr79TAnY1QdnF14D5GpU3sdRpyjowoLXWNgooDIS3oVYSd79kzaSG/GVKNm1CD1Q
 wLYzbYTTrschVnzzliWIxAedZTiNOJl5CIWB3wjZoa+i87tBUGq75A/3nOLNRCQgCYAps1KkS9V
 lY7PyuLoLVE0RTWLnnsHDfr+kaELlUrDZDtUvidXJkop44kKOxfk9EEFhjq6ZwswSy3boBUmBJC
 TeJs6W/ScdUDvv8UjVkFNiWZ8AROgzr8cFnPxtcf8afrhQAsybPh2xAp5vwxK1RUc2CJYJGyR09
 VM657+SQA8/0B5JiMbu0bo3JF/H8pVGhM8HplPj37v4/iBYEWKKeP5PNCdwPWYF9Dr+DbCglqdh
 CMG0ZcR8IshYJVUZXClBcHZpdT8K8ezXlNcvZBcj51xmmXW3wUAZPcBmiZxow0p+3Iy+LFqHi0A
 AlZ/rMX2cbfs7Tw+dmouHXdNA4yaQIClLsT0q7810N5S8u1S1eynQII+zhI6Zm3icuETeouAZ1S
 TssOM10iybwXZtVVEe252zGyvRRM=
X-Received: by 2002:a05:690c:e3e9:b0:8b7:c82c:b39d with SMTP id
 00721157ae682-8b919261e1amr11997827b3.33.1797977302233; 
 Tue, 22 Dec 2026 14:08:22 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8eca28c3fsm47010007b3.39.2026.12.22.14.08.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:08:21 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jesse Brandeburg <jbrandeb@kernel.org>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: [PATCH iwl-net v3 1/2] i40e: leave DCB state unchanged when port Tx
 suspend fails
Date: Tue, 22 Dec 2026 22:08:19 +0000
Message-ID: <20261222220820.1792330-2-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222220820.1792330-1-jameswidner2@gmail.com>
References: <20261222220820.1792330-1-jameswidner2@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During a DCB change, the firmware can reject the Suspend Port Tx
command. Before this command, i40e_hw_dcb_config() changes
I40E_FLAG_DCB_ENA and sets __I40E_PORT_SUSPENDED. If the command
fails, the driver requests a PF reset but leaves both changes in
place.

A dcbnl request can reach this path when firmware LLDP is disabled.
Nothing in the PF reset or the rebuild clears __I40E_PORT_SUSPENDED.
As a result, i40e_vsi_stop_rings() skips the wait for disabled queues
until a later DCB change clears the bit.

Clear the bit when the command fails. Change I40E_FLAG_DCB_ENA only
after the port is suspended, so that a failed suspend has nothing to
undo. The code between the old place and the new one, which stops the
VSIs and sends the suspend command, does not read the flag. The
transmit path can read it until the VSIs are stopped. It now sees the
old value there, which matches the configuration still in use.

I found this by reading the code with the help of AI tools. It was not
seen in normal use.

I tested the failure with KUnit in a QEMU guest. A stub made the
firmware reject the suspend command. Without this patch, the bit
stayed set and the flag had the new value. With this patch, the bit
is clear and the flag has its old value.

I tested the normal path on an X710-T4L (NVM 9.53, firmware 9.153)
passed through to a KVM guest, with the link at 1 Gbps and firmware
LLDP disabled. I booted each kernel, without and with this patch,
twice. In each boot I changed ETS with dcbnl from one traffic class
to two and back, three times. Every request succeeded, and the
reported ETS settings and transmit queue classes were the same in
both kernels. The queue classes did not return to one class in either
kernel. The firmware did not reject the suspend command in these
runs.

Codex Daybreak, DeepSeek 4.1 Heretic, Claude Mythos 5.2, and Claude
Opus 5.5 helped with research and tests. I reviewed this patch and
take responsibility for it.

Suggested-by: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
Fixes: 4b208eaa8078 ("i40e: Add init and default config of software based DCB")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Changes in v3:
- Do not change I40E_FLAG_DCB_ENA before the suspend, as Arkadiusz
  Kubalewski suggested in his review of v2. Nothing has to be
  restored now. The helper keeps its old signature and the caller
  clears __I40E_PORT_SUSPENDED.
- The bit is now cleared after the reset request. This is safe: all
  VSIs are already down, so the reset does not stop their rings again,
  and the rebuild takes RTNL, which the dcbnl caller holds, before it
  restarts them. The race noted under v2 was about
  I40E_FLAG_DCB_ENA, which this path no longer writes.
- Dropped the Suggested-by for Jedrzej Jagielski, because the change
  to i40e_suspend_port_tx() that he suggested is no longer needed.
- New subject. v1 and v2 were "i40e: restore DCB state when port Tx
  suspend fails".
- Tested the normal path on hardware.
- v2 went out through a mail client that replaced the tabs and
  wrapped long lines, so it did not apply. This one is sent with git
  send-email.
- A failure of Modify Port ETS or DCB Updated after a successful
  suspend, which Arkadiusz also asked about, is fixed in patch 2.

Changes in v2:
- Move the failure handling into i40e_suspend_port_tx(), as Jedrzej
  Jagielski suggested. The caller only saves and passes the old flag.
- Restore the state before the reset request to avoid a rebuild race.

v2: https://lore.kernel.org/all/CANY+HFeOn9f3ihaC2PZJX8ycvBWOSU17ENH77=fM2DqNvp+0pA@mail.gmail.com/
v1: https://lore.kernel.org/all/20261221030835.2626358-2-jameswidner2@gmail.com/

 drivers/net/ethernet/intel/i40e/i40e_main.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index abbc71e81..937d95360 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -7013,18 +7013,21 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 	 * and suspend port tx
 	 */
 	if (need_reconfig) {
-		/* Enable DCB tagging only when more than one TC */
-		if (new_numtc > 1)
-			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
-		else
-			clear_bit(I40E_FLAG_DCB_ENA, pf->flags);
-
 		set_bit(__I40E_PORT_SUSPENDED, pf->state);
 		/* Reconfiguration needed quiesce all VSIs */
 		i40e_pf_quiesce_all_vsi(pf);
 		ret = i40e_suspend_port_tx(pf);
-		if (ret)
+		if (ret) {
+			/* The scheduled PF reset recovers the port */
+			clear_bit(__I40E_PORT_SUSPENDED, pf->state);
 			goto err;
+		}
+
+		/* Enable DCB tagging only when more than one TC */
+		if (new_numtc > 1)
+			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
+		else
+			clear_bit(I40E_FLAG_DCB_ENA, pf->flags);
 	}
 
 	/* Configure Port ETS Tx Scheduler */
-- 
2.43.0

