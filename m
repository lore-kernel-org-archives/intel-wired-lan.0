Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32253606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 15:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=TqUzpYHQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t/RvpnRB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0C5DA807C9;
	Fri,  1 Jan 2027 15:41:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZzZt2vkZLY9S; Fri,  1 Jan 2027 15:41:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7B68D8024F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798818095;
	b=K8rIEVVLX17GH7NRrl3Ws1FslBJRxKnXV/v2WZHv4PZnWuGCwRI4ar6vf+Q+f72cT7By
	 N6J7HtElJuPFzodN/cHoGPglhP4p9eW7erZtteTQjq4g23/6mn05+VjqzAMlG+vvcDJJy
	 P+ZGDl3BtCDYQ7flF8Q6u3rTnASUyA00soL0BTz1xdGtnQD8y3cvhI74VdTehzKL1h2iR
	 TlJeHe1aQEwhKoipO9OOj/Yjh6LQ/IAf9tc6gojguF1zqyC2GweylBTADst8NvovjOVrS
	 UDNO2ebkuelbqyz/6yh5CX4iiN27DDNCwUcH2d1Uoe8vbByUC+d8xjglclz/Tp7MyWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798818095;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TP3pw/0ye0nWgsmVqSZrF3h2tO0Q33PC3xAIbgulMt0=;
	b=UMfjf4b0uOrJsGmI36SYF4vWQQCFbKoxSYa0XD9dVMiBB8uSClhqIrFsGbkHZwLIXamM
	 2ZFwm8CC8/N5uNAyt1lpf48E/6tewaeAT/cSlGpAv8/yS+C087O/0VlTP/pRBTlZFgdQn
	 KpHVpSmzjeOj9TQXZ3Izo+fwlEfHs7SGVWC717okTiAPbG6Rhb/fT9Nf34Z5v3WkYMSCR
	 OPMNt/4msxvUUbDkkgqJHT33Rz22ewwhItQ+qfJQHHoxcKsLqlj4uEmj41IYJxJDmFvgu
	 KciNMIXC7hL0qRTki1Ul8V+vvPpg/Dqx/ELuy/6pgLcy+/gMpp46yBadKxhfYgAyhpw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798818095;
	bh=TP3pw/0ye0nWgsmVqSZrF3h2tO0Q33PC3xAIbgulMt0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TqUzpYHQfp7i1PJXNXpD5vIdTWX1ssSXoy6cUxmN3scJ+4APPoLcUlyz6GieHYrPz
	 BCRQrQRIipDQQB1MILGo12g5RGnZg+LY4nqkLaAVzd/rd4DKnOISJhJbVPPuz1eodS
	 ChW2Kb54x0X1v+RV9w0N832uvMTKjzgSXQLl82bVD+c5MZ4hAkAGKg763HW10Svo54
	 jSU6ptYcITlrPk2n4Xp4tmFpxDldGt8ENbyy2ZjzRUNBROu2QfZ+HUAnTFlQDbZY8M
	 KIs3o6spWF4k1wLjKTyjuFlkAUacE9KRePU0m5LAlBFMPFUj1hrSDc75SQu6koyw91
	 EQoHB8oRVlWjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7B68D8024F;
	Fri,  1 Jan 2027 15:41:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F40323C4
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 15:41:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E4F5140902
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 15:41:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8WOjuY1sA4hT for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 15:41:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BB46F408FC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=omermetekaya0@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=t/RvpnRB
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BB46F408FC
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 15:41:32 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bf4d6d11e4so2753165e9.2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 01 Jan 2027 07:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798818090; x=1799422890; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TP3pw/0ye0nWgsmVqSZrF3h2tO0Q33PC3xAIbgulMt0=;
 b=t/RvpnRB0yLHAVNVtNKEvDJLI+XUC8/wGn3eTmL6Jt/p6eQqrIqj+EM6PxJ5fqTRWI
 8zDN9knTxhUWcekaYnBnkmfwsSgLpWV6hlZejgA5ZzmjWbh/fJNk32qem+uWM7ngfzGF
 nBOsQ8EwhdXdXwaWWYShfseb8PGf/lE/fiumoXyuTMJc99t3l8795qaMpRY45u1KTjFh
 Ig11yCbW7+75uWGCuMzsCqA1Z3k8HUduiACbJaqw4WcJECfjVAf1JAWfJwi8MEK5ekAA
 +ZC53diDa/t3J/k/1nKESVK/WmA4l7WPx1x7pCKx4dyZVFH7jFVHvDerEbFnP8vYYX05
 zjjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798818090; x=1799422890;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TP3pw/0ye0nWgsmVqSZrF3h2tO0Q33PC3xAIbgulMt0=;
 b=dqHF+F7SwbSlkjqBkKsqDNFkaS7w1WE7GTyUnZOJmys4qi/Ks9WgiMJDmms6QFI4xF
 6YTqmo/w2vFktAX7j68h8RGBTObSe6tZs2uLMFPMnwrNzGDuut3ZGFtM9W8424u/738U
 VMyWmwnG/khywlk3O27wRfE5n954qTqnCQQe/9o4X7AXBzJO5L0jRYe0xNdyss8eZ2Aa
 2NqaxfnfhfyY76njACoekAWZDrT4fIfo02rdweydGFzv3MWppPr/uZvJJtYGkPRaqHvO
 KpVuDXn6/szu0QyFnB/QFGqMhq8h+kBfqGbNDiFKBZlXJN382HaK2hli3aK7DRW6eEyV
 cRdg==
X-Forwarded-Encrypted: i=1;
 AL+hErEqUZ38U6GDs2HxvO8YN61NiVtNeTR2tqTv92DYR/EL3rwfQiKj2v/BfRXVZ349RGxMNNNEpynoPB6zp9IdCGg=@lists.osuosl.org
X-Gm-Message-State: AB4q+uF4/g9uIDpmUheYDLa+S0bjP8mm3wL54LOKz/O3aBFPeNlBLXMi
 Kkgz+/CNDMdDGvrV5wCCIZ2HZc0MwPHOBZLVHcUV5AkH3yexl6c1H0b4jIN3bIwULqg=
X-Gm-Gg: AZFdTZdW1Epl/BmR/ieKpQnNfju9OlJ46PPO4VMhnd+2nqzL3Al0hW/xMW3nX+aJbsb
 jJAv16i7BH92Xg/e4kWPTKLgSww9Ncs309iSVeVu7pkx2PWuv4bN5sbQZAdVAMchJcSVhEsZWlM
 iii62hrrCAVNnGusAJzmf+q+l1LNoSYOGkIKVMOP931Fv0wfxJJx69yX7A5eIkao2AbhNdMI2BD
 muzjBluWgO0B7SCUAIpql7/APrPDw8cZ2S1atK1LexyOdDKehFy8TiXSRzcQGqScYcOcoMa+k7w
 NTEZ4d4BsBCmfMk/VfF22k3h+vfinuKLRGOW+jCse9P1PWIqHrQACPxdzvNQSgOecb5WMBCSF4s
 6H9MSm2RrKFzsAfEm3B9q/UDE7vdUDi7EGQ/+JbZvVwYgVngL7stgsc1UcC7UCYgz1eMl7Y2gS6
 LZLLtpxErzlkMASOmqVd7z2VP99Q4ab5Qm2i+On05FKrtTcYjFGRDtKaYzR4wigOkUSmiLrmNI1
 jSLwiicxHqnpYLb9Z2IMYkuB5r8O4O3g1RA+gKgaofjekLqSF06LcYISfqmGu/9FqywMW6Vz4p5
 8ehR46n/UjFlhsLUsonfh/kWswtDJhUVHBHYBU4oKExw/ul0
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id
 5b1f17b1804b1-4bdd20f7c6cmr485706825e9.7.1798818090508; 
 Fri, 01 Jan 2027 07:41:30 -0800 (PST)
Received: from metepc ([46.197.184.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb7f9889fsm836835535e9.1.2027.01.01.07.41.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 07:41:30 -0800 (PST)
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
 Shannon Nelson <sln@onemain.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, Leon Romanovsky <leon@kernel.org>,
 Raed Salem <raeds@nvidia.com>,
 Steffen Klassert <steffen.klassert@secunet.com>
Subject: [PATCH iwl-net v2 2/2] ixgbe: set the offload type of SAs added by a
 VF
Date: Fri,  1 Jan 2027 18:28:29 +0300
Message-ID: <20270101154101.574462-3-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101154101.574462-1-omermetekaya0@gmail.com>
References: <20270101154101.574462-1-omermetekaya0@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ixgbe_ipsec_vf_add_sa() builds an xfrm_state for the request of the VF but
does not set xso.type. ixgbe_ipsec_add_sa() only accepts
XFRM_DEV_OFFLOAD_CRYPTO, so every IXGBE_VF_IPSEC_ADD request fails with
-EINVAL and IPsec offload does not work in VFs.

Set the type.

Tested in QEMU by calling the driver functions on memory
instead of registers: adding an Rx SA for a VF returns -EINVAL without this
patch. With it, the SA is added and can be deleted again.

Fixes: 62f6eca5de10 ("xfrm: allow state packet offload mode")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
New in v2.

 drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
index 138d35bd1a..8331869f13 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
@@ -924,6 +924,7 @@ int ixgbe_ipsec_vf_add_sa(struct ixgbe_adapter *adapter, u32 *msgbuf, u32 vf)
 	else
 		memcpy(&xs->id.daddr.a4, sam->addr, sizeof(xs->id.daddr.a4));
 	xs->xso.dev = adapter->netdev;
+	xs->xso.type = XFRM_DEV_OFFLOAD_CRYPTO;
 
 	aead_len = sizeof(*xs->aead) + IXGBE_IPSEC_KEY_BITS / 8;
 	xs->aead = kzalloc(aead_len, GFP_ATOMIC);
-- 
2.43.0

