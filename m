Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE37606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 21:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=WbsGPHiI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdB/lut8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 19A898236B;
	Fri, 18 Dec 2026 21:17:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zR0HZco48U6K; Fri, 18 Dec 2026 21:17:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9E93082267
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797628641;
	b=qeBa6pbiSc7hXvXJKB/1eqTBSfrjZCon5xjpWsF2K5lwYxFcjJAJlJO/itNcNmcTTS2F
	 MF5AJLsoVxLV2ao+8OMVX14kVpQZX9HVUir7I/16Xsmni0DJjq34J1SBb9TpyItD1KbCU
	 uKmv3Pzsvrb5gn02S3xTjUts89LBOpTrHr4UxUqJR0jqs2N+PNKFlIuISeqYqa/Caz4UU
	 tt60mOyJUsOMCDqbFbjR3mnVGPg5BWKICgb0g+3V8zJkpykjAg0k1VLdDuZPsQmsfcePO
	 Mo/nUOJvJmoYbepiW7skWgWfdfviIBAL71AdJx0Xf6CT5lrVekgcyopJMv4+HktmP3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797628641;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3mwcnSymJj8tNmLvHEY2c0dF0au5qw4Jlv65/gz4Ejs=;
	b=Lz7LtzQBu7Qb390prEr4jOLMzzK8/K1X3r6dQZTzDBZaBpPOpkhk/de1JBM+ybUHjADN
	 2NPcD20NfsCMH0fxth2OvX6779NcAy9SGrvBxijpWoTmM7W5ZYxV2kYngmFLhbvFXaioW
	 3H/MldfuJCpvw3cVph6Yh1N7INeSTy27kmi/170wJCQWoV6fQmS6tEgc66Dl0cPC9QyVb
	 A7+n0vW0hbIXPPJr2ov7qvZUn41RHFTLw63kG/Xjzxevc9da4iDPE9/UVj6ozT7YCerzX
	 g8SBgQwv/JJpzGhucwDBM8RQY2QrXTC6BMLQ4IPiVfTyNCgkIZ5/W1G/DGM8FODIuPg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kdB/lut8";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797628641;
	bh=3mwcnSymJj8tNmLvHEY2c0dF0au5qw4Jlv65/gz4Ejs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WbsGPHiIHKxb6yukrH16KVgewCPALUoBdwmb1GxRy3xhSzLr+iXiYJflWLnSHN6ZU
	 PrLrTE0x/FXAavIBDZ1Rs1ixBkQURHCd9nkACgJIhfAAshOzVKV6qewf209MGE2Kq8
	 r5DdDoZgnZtSdEDn+7XMiEcLlCcp9RhGP4jzHBWsmAHHpLvODPWVisKOtDBsJrlU5W
	 3E4WrYvUYMkNxcCXajHB+K1AMfPX6czrdSUQNoSz81BNnnOcF7rTka1hbVe2V5JJkE
	 knRZY6Y1fUT50JniuWCjGWPBAthmalKYkSmp7gbJweVOtEsW/0LiAKqbmowRGMpMSi
	 t5vDfJLAIE3jA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9E93082267;
	Fri, 18 Dec 2026 21:17:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 86259F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 21:17:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6C19D8207E
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 21:17:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BxHRLDpD48SR for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 21:17:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D004C82064
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=kuba@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=kdB/lut8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D004C82064
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 21:17:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B6AFC4373E;
 Fri, 18 Dec 2026 21:17:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 512651F000D9;
 Fri, 18 Dec 2026 21:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797628638;
 bh=3mwcnSymJj8tNmLvHEY2c0dF0au5qw4Jlv65/gz4Ejs=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=kdB/lut8AZGPA/6ZssbIbxaO2XtxUt+bwzndd75A7Vc0j3gEJb4IJ2K4JhbAX1xoC
 ZaCkb5uToilhNE4VJTryRCg/G4v0ys0FGCw7WIpikYsbVVdUkitQVYnOK9Fai+eB7e
 ol0LsK9iqK/a/spESJeIkwL3siuG75pJGS3JCyEoUiV00toT1gXzkFV8W23otzKcCE
 VE6+YVV0HDNJZjhS69z/VBJHd7oeRMF07mNdMGDXkue9MAhUspeXS8ia7aTQN2MHAt
 MMpj6iSi4vn3h573/4dlMJ6j95MqFFeMNnVDriyxvARu1zIA8vPfAgv/zfhm+ZsLRn
 ICiSIsGdOD+sg==
Date: Fri, 18 Dec 2026 13:17:17 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: Alex Guo <alexguo1023@gmail.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and
 PHY type dump
Message-ID: <20261218131717.198a0fe3@kernel.org>
In-Reply-To: <98d324fd-9c8e-438b-9ccb-e3c4598e4b6e@intel.com>
References: <179670319189.1332326.8872307673988752534@gmail.com>
 <fb49e96c-1d94-4bc4-a57d-5c1a7ca35cdc@intel.com>
 <20261218114849.7e7887f8@kernel.org>
 <98d324fd-9c8e-438b-9ccb-e3c4598e4b6e@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 13:08:55 -0800 Tony Nguyen wrote:
> > To be clear - I don't think we will directly take patches tagged
> > with iwl-* Please take this one to your queue  
> 
> Would you be okay with us asking the submitters to resend acked patches 
> targeting net?

Yes, that should be fine.
