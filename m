Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B4F606A684
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=iQkoiomT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cs832WGG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 94BF760616;
	Sat,  2 Jan 2027 14:11:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SKv6exf-o0hk; Sat,  2 Jan 2027 14:11:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E35B46061A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899115;
	b=kNL+36ZQb3UkaVYgJ4jlwv1uiFSw76mD3co1dd9PB25YxicI8cDLIHuRac5pbDZftDD1
	 XOxc8wUaVyEooRsN3kuPUbcK+iLTy4O1KrZ8I3ybIBACp1XxvLBZey61dH5v0FSkUXc78
	 j+AqMquuQyH2EkEX9JIzEvWF2nD1Q5vYF2gaPfvPDtlf4MUCFqzGhOY2idVwvBJzBrx3s
	 lowkijAQhxya3sp66Q7CVfLnYxc2JdIpGmIInSwf0EwHFyGj89m5/5zZVKLl+fmApMHLV
	 3psX6K0jLyrQAW/hlrTaxN5k/P4ppCbff2lhJnAQ1QQNOahu0NhfAD5mrxmL9xBUp1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899115;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hVRLRccXxbBCsFXmcW620AL7qL3u9v+SRgrYa0Ef9RI=;
	b=lDsoFLvzKpv7PeQCc5+wTKIJ3yCut0MFJPAdurVANvnHCy8VyrOd/9/wqVweFsx8C/oX
	 az/k6vRWfIcCuwxnvowZHmeKYdRTywqUzBFnnWjeRLmKBPSNaszwFOYfTP0u5qt9+6VbN
	 ybICa+PBx5KSxGIaLYyp3k9QC7qlk71NoSuYRgBSVdv1eqRPjUj00GQY1Q3On+z+m0DWS
	 HrPX4svKCo2RCLTJj1SMZhtc7WMZFeeQvn/Eyd3odA1OJnTc1TYe/nF0eGTc9P+DWd9Z4
	 ZIK6shTUSCIHAOisQe05FikTpAvfQid0J2uDhY4QCa6WGUgxfmV38oqQf+PWofdClwg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899114;
	bh=hVRLRccXxbBCsFXmcW620AL7qL3u9v+SRgrYa0Ef9RI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iQkoiomTa9wCQmg7ok4ExEdDeO2ffbGsNzeLzk5qPeAzNgx15YL1pwwgoqSp9N/Cs
	 2p1l0Iyzeu7nPkQTgIMApkmYtYA4NZk47Kwgd2pIe9j5gYESdzyx5gkxsvJOt+sCE8
	 n2AMDRG5m2+5KZMJVaWJ+JuPLQQeW4nWEdS6cJEsRpBDJ/JYchQuMUZUm4vk3EyzTJ
	 CrudoyFWEmQSQCgqfIota7yGuxRDpx6NDOz3gQDfm92vYXcaetu5gjADaByefkRfaq
	 eG0evSAwi27t4YG2RAgojuwdFjmOEclCMvHlxpq+4fzVeJkl+MVNz/vzBUKObjXSYe
	 NG6W5o8fEqlrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E35B46061A;
	Sat,  2 Jan 2027 14:11:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id F21EE3C4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 14:13:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D863280BB6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 14:13:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JTw_SwxCnp7M for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 14:13:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0158A80BAD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=omermetekaya0@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cs832WGG
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0158A80BAD
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 14:13:29 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4f16b711e33so2622144f8f.2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 06:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798726408; x=1799331208; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hVRLRccXxbBCsFXmcW620AL7qL3u9v+SRgrYa0Ef9RI=;
 b=cs832WGGR7CWk0uywHbNE99e77euqAThSRSn+mlfuYckNHSulVWZF4dGZfFha8nJZn
 3WYoCXFPTA7/HskY6WAvlRaZz6W6YGbgq3tVx9KOdNT28C2UZ2U2JM6SNpNGxoxU//RS
 u3rutssB/SOtNEWLuqCyi3DQoiOnVXeXbfYdNvsseHZRdn9ML2LE2uxvnOSEMoCNdU6q
 P7foEZ1WiPzpotjRLfqBFxPavFrSQYnOp1gZmzrTK4gvaOasNmj8XJKyuv6bH3SNKIRY
 UimcrKx/UhwtGp0QYaaScGKOnk6rnKZ4VICld+aZ7StJwVKdZPMgxqupQH+IsbbBIehU
 JxFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798726408; x=1799331208;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hVRLRccXxbBCsFXmcW620AL7qL3u9v+SRgrYa0Ef9RI=;
 b=zdPlLZ6gl710s6N/kz4+2b5yIAGkMyt0O1MNUZZzJzygCeUlM2a6WDAA16qTwWcPW+
 kud2sXm75O4BirNjDoRP3F2d0ip/c8vaz+FjXvMC0aqnsqwu34QYM519KzLJ95zVI1sj
 v0lAfDbzUAB5o47LeB7K1WRumx0NeviRmpJdEYx/XtagPmSy/llwxcuqBHdrfpGrzDoK
 52/yJd9uoYBvJRLsHy+GLvWrDKmkAehVTRfExw5NgFEBCX8V7JQCJZuyM3DUPR3ht/ts
 Rtw158WoqJdOzhXsWtBk3knVvmU/aBtc+omBZS6YxQIDLlTjLBV7pBbUajC7WBhCTUKX
 l/UA==
X-Forwarded-Encrypted: i=1;
 AL+hErFwUG37zrPp2JKtHEPXxZoQWrOVAMMAkaN3Q2kFfNp+Qaz4zTicOlrtEN41nRcPryDGw7EHBtp447qRRMsEsb4=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHvyPvs1GktjKY/QqlhYr/AyCtvlsD9/HJoPMn9mPuCtQM6twWj
 dJxzpjS2gA8AuxHRiXVRSdQX95z/GVqZLPRw5syI59w06OjmrFDtNUXZ
X-Gm-Gg: AZFdTZfadQbd2CUzZx6LubqRl8/4z1Or0ZRETCvqtShblLyePN4TBbcWzN5tQpay69F
 tR0ejdDsa/ugGInJ3RfSFJUbGTRE5rIzZGXAj5HU+iiaHyabqmK+xYZj7uqAS0C+9ytdya8O9d+
 LVWLlrKNN7HOGp91z0kMT38cgFE9ZnUj+CtsCz9clMrkGHXVy0RLYtwHnsZEnBVaVp9VCkc2TKj
 VRw3kDYWefhQ5irK0FvrLZd1qvVaiLTP6lpGXbLZ1yugu9Wm3hcBoUN+n7dfrmvSnuAT766/AsC
 mzISyTiRnfyb6UfIcWTutrGFFu+DKOc1e0ydUYrgOwZzUPcP/bxXSVX2/SVP//t1gTx3hKD4kib
 Kkm45iypZAW7w7QaJlFMvxGSXRQg7e45RM7KpwlR20H847X+wx5JQ4Sd3PfBGIsRLHkRJvpcADJ
 prNyHuO2u8Chc2SfuZIIaQvsBUczH4yA8ufSOMEL+xelSZ0Q3QG2vWHhsMkc1BsqG0MXK/wx3A6
 HjbbssUsValmVHpAk/sJD7aSsqdcSz13jYV+Eg6iHl8Q9ncHTDhyvOKZsTe8G/l44fJ2KyA6jx3
 yOgXf5HAyDlGDfK3YcE7PsBH4kNSvYk=
X-Received: by 2002:a5d:5887:0:b0:4f1:5b9e:9234 with SMTP id
 ffacd0b85a97d-4f15b9e988fmr31131505f8f.13.1798726407788; 
 Thu, 31 Dec 2026 06:13:27 -0800 (PST)
Received: from metepc ([2a02:6ea0:da08:3030::14])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm70405369f8f.42.2026.12.31.06.13.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 06:13:27 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Avinash Dayanand <avinash.dayanand@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Ashish Shah <ashish.n.shah@intel.com>
Subject: [PATCH iwl-net v2 3/3] i40e: check the number of queue pairs a VF
 configures
Date: Thu, 31 Dec 2026 17:10:08 +0300
Message-ID: <20261231141228.366722-5-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231141228.366722-2-omermetekaya0@gmail.com>
References: <20261231141228.366722-2-omermetekaya0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:45 +0000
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i40e_vc_config_queues_msg() accepts up to I40E_MAX_VF_QUEUES entries and
checks that each queue ID is valid, but not that IDs are unique. A VF can
repeat an ID to get vsi->num_queue_pairs set to a value above its
allocation. i40e_vsi_stop_rings() uses that number for the Rx queues, so
the next reset of the VF also stops queues of other VSIs.

Reject requests with more queue pairs than the VSI owns.

Found by Sashiko. Compile tested only.

Fixes: 5f5e33b69709 ("i40e: set num_queue_pairs to num configured by VF")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index 2c17b29997..5e03b13e0d 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -2372,6 +2372,10 @@ static int i40e_vc_config_queues_msg(struct i40e_vf *vf, u8 *msg)
 			aq_ret = -EINVAL;
 			goto error_param;
 		}
+	} else if (qci->num_queue_pairs >
+		   pf->vsi[vf->lan_vsi_idx]->alloc_queue_pairs) {
+		aq_ret = -EINVAL;
+		goto error_param;
 	}
 
 	vsi_id = qci->vsi_id;
-- 
2.43.0

