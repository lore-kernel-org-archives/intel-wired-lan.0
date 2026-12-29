Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8736606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 00:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=TRhqEhL1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cetXKsJb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8626760689;
	Wed, 30 Dec 2026 00:58:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xlBgU1DBR5qP; Wed, 30 Dec 2026 00:58:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D69EE6067D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798592290;
	b=nK93Jy8G7MTkELw/jgyo/kOJeZpihDEiM1hsZT+zTjFcBsxKzXPrwhF1uc/GmZUOnJLA
	 oOqL1+uW3rFydpLGEqlJdnV2PGMqh08Z2CH6mbiLypxvMwPG2O/OrJOs5GZMekfzRpCm7
	 q/+AIDG6YAm6uQ/tfTNbKp3fY4Qqh699fpNPUmkatm5UIndrtJZSeBuHWDY9smF9E+8zd
	 kF025lJ3LmsbzmGP2tW+71/pX9CK7IgUdRcQp2Ir31e/Hq8HqkhFVH+ZgF3bp5GXsz09D
	 +cFBBcldEt1/6aNYmcqeJPgJ8KODQ+6Suvmcz/GA7iw8HdSuTnY8idnrdGt6FN5HHPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798592290;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FwEK4buTYAIVmxGKcXwJd2UViaOeLuhEYQhc3zMmIgI=;
	b=GRdS4yZiIMRA3k1vaMYDhQmvvIp2Jpr9HEuyT/isqCCY6MhCkCl9wUmrEAJ3gy1eOetD
	 y89Oz6bDl038WxIPXiWWHFWlIFqbpEoWNhASJEDExZUae+80syid/DQvnDKpKOIJCSiSP
	 n7mlJGUylmwDwOge1YExi842DtCiQFun+gv0n3g2Rkb0rIIW3JTAhTMziTqmeGh/+Nbxy
	 ni0ewa7wCHQlHJfDwQ/I44YQywYgCYEJsec/FJbZ6OUpTaNVo4bEDmoQR3Q3gVxeq9Pvh
	 QAM8mU/YkT0jC/ZRKEeiUgwYYJBikUiyl15PgDN5qssAj3FAj3MFjgSX9vU2LVuoCNg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cetXKsJb;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798592290;
	bh=FwEK4buTYAIVmxGKcXwJd2UViaOeLuhEYQhc3zMmIgI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TRhqEhL1i9eoQ1h95C//pXyWpLkdoFq6uHZSZluCej/Xfonj05Jh7EZca2tw5BFDz
	 PdOCrocZ63wDsXfgWZ45tS0y0Jqsm+6E3pfvPiiRxVfuUJKvisGLDA4fh+8Vau/FJQ
	 dUoYxy/mJ7xw1pV0oM7kQxaal1z3PMeb4L3OZ2OiVS4JXEUPSmJZU7HQeeL3xLPcK4
	 DEm5RreKByxJSZ8xn9ksLP0mVApsFcW/CItRZMoyQRkoB+hzqnycEjR3i39/wVN584
	 N9aW68WVYqnaNc9PxCQluL29yzaH2EYZKMdAAf2e5DjZbJflXaA3w3NktAU2UUQ1xo
	 FiTXs+FYMHBVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D69EE6067D;
	Wed, 30 Dec 2026 00:58:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D85029D5
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 18:06:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BD9B5606B3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 18:06:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vy_I-2Ghn4VM for <intel-wired-lan@lists.osuosl.org>;
 Tue, 29 Dec 2026 18:06:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C8E0A6069C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=omermetekaya0@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cetXKsJb
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C8E0A6069C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 18:06:06 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so43071535e9.0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 10:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798567564; x=1799172364; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FwEK4buTYAIVmxGKcXwJd2UViaOeLuhEYQhc3zMmIgI=;
 b=cetXKsJbHKp11HTArkEp6ELYQNK3yJOj91KmT9xYNJ++w7EzPdlTtHxiSBxYFjL4Nn
 B3v8e56+eRC1QKeMxqokx8CqsS0oPdtdgfNQQJkLQ/bSnLtVgptMPOjs+th3Zhy7PRBT
 CmFGnC5vebNpa6B0SjYHSvDHtpJsVK+bWQu6C7mlO58wZRD7CvW9qJ2ILhkf8dRf8jlp
 aVY9k2Ic0viIo+svPY0VMCvux1UQM+SqzfHEfCuzQT7Kl/D4VBjZ9xaK9T4ulqoNR0t2
 Dy9z6d9NusvEwASQ1hkOl3Sihgn05L8YXul69OcYy/C4UdBzrySIX053vlcEc1KXMXBl
 b9Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798567564; x=1799172364;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FwEK4buTYAIVmxGKcXwJd2UViaOeLuhEYQhc3zMmIgI=;
 b=DB5zEGzlp60ijObelyBZ6Eg0DdLn8dYGncooHmBawqUr51TJ3cYIypK7vlLgHpQfrc
 iSQNCztzVTdmpViKWhgb1lpzcK0yJx8vneN3NVorLXnWA06FGc9msxLZ6HAYeHdr0e5R
 3M22g2X21KeNmovrMaBzGoPLKsLsx3GtQTwzyaJlJ5/PlBlkz2OVwUVWW5bqkHMsL2a/
 JZlWoT3eh4nbXManhw5QoPmThahocybxA1dDsEyKVJyzGBLRjrbT8KwRMn71yTLUhawW
 x1kYGPZ/tXcRQqYvqwvTP+K/tKBPHVco7tnOiFNY61XAcDVqdsa3Tqm7OST9WmlOj5Du
 Ei2A==
X-Forwarded-Encrypted: i=1;
 AL+hErGvczxVylo7+3Hm37ROmty//NZW2AsljOXNBm6mcBw/wiomnNsSYxrx5ClmpYyVr8sgsWzzcrabilkcrli+mVA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGP2aWi9WHFYbXS+BIwiJuE9OMpJob5CaKakb5GAmbPohYWw2KV
 UKr/Ll9Q0KUPWZulh4WwVqi9cbMg20tYF85xfIrkFWzZ5HexvoLsO3ms
X-Gm-Gg: AZFdTZcj/MgUOiSVIgv6asl0WCiARAamgTcsDwA+K0DiZYZCR2C8NXapBhg09U3f8CL
 GXHe2UaeJ9JfEPMKceVGCgEz4HRzgJ6MuUUvVL0hS0lStEpl3LuK/B8Mqhs6slaSZ+22aVKdOBd
 p8UKbvAD/gCsyXsO2hkIhPEBXDk2Hf+vV7aMEKYO5Xk0srOSr2KsaOQlyLDUTI3dJMIC8kZbu0u
 xSdu8YMwjlfJUPJ2Njqdk3Z0SZe2dmHUINYrvMIFGAfPfvYp5GbzLvT45IXeQeBnpXzrQ+ZhEpq
 Ud0RCHSNrTYgVNeXs8pGBAXiO8wM7guZk70BX80Gv3+L/DQF1rIN4S3fSP2Fk2YT0sWnp6MGju/
 Pd7oaAf2hI+0W7pqV893sHY6SId0Hk12eTeVGV+LBTOygeh7F31gKrNTgIUQ3KJ5Ltc5Qg75mhf
 1s9ryYlVjCJ9uee4ymyjEd3SYiKlLsNUjBFyxC0rtDdcQOuesOAqo76dLLf+WYkra6oFq1KKUrb
 VbOrJ453lsiFaDCC8LBLmnx/UIyNdRfEw3/iuqZyGh5M3JFS4tzrnZ6nhSB1S1YpZ67+NO5lLal
 KhZbAHhxD5O+3bfrPIZGeckXLzIKexcBaq/XOU2IJjDz8JJV
X-Received: by 2002:a05:600c:468a:b0:4bd:c197:b827 with SMTP id
 5b1f17b1804b1-4bdcf8b7635mr399718275e9.25.1798567564135; 
 Tue, 29 Dec 2026 10:06:04 -0800 (PST)
Received: from metepc ([46.197.184.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm815619485e9.4.2026.12.29.10.06.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 10:06:03 -0800 (PST)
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
 Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Ashish Shah <ashish.n.shah@intel.com>
Subject: [PATCH iwl-net 2/2] i40e: check the number of queue pairs a VF
 configures
Date: Tue, 29 Dec 2026 20:58:26 +0300
Message-ID: <20261229180318.585680-5-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229180318.585680-2-omermetekaya0@gmail.com>
References: <20261229180318.585680-2-omermetekaya0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 00:58:08 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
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
How to test: send CONFIG_VSI_QUEUES with 16 duplicate IDs from a VF, expect an error; reset it and watch the neighbour VF.

 drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index dc71f11f795a..81316b04977d 100644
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

